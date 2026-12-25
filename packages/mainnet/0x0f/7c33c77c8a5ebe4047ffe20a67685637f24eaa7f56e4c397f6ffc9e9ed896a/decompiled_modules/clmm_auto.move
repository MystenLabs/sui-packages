module 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::clmm_auto {
    public fun arb2_bluefin_bluefin_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg1, swap_bluefin_b2a<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_bluefin_bluefin_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg1, swap_bluefin_a2b<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_bluefin_bluefin_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg1, swap_bluefin_a2b<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_bluefin_bluefin_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg1, swap_bluefin_b2a<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_bluefin_cetus_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_cetus_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_cetus_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_cetus_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_magma_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_magma_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_magma_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_magma_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_bluefin_momentum_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_bluefin_momentum_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_a_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_bluefin_momentum_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_bluefin_momentum_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_bluefin_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_bluefin_b_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_cetus_bluefin_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_bluefin_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_bluefin_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_bluefin_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_cetus_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg1, swap_cetus_b2a<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_cetus_cetus_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg1, swap_cetus_a2b<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_cetus_cetus_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg1, swap_cetus_a2b<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_cetus_cetus_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg1, swap_cetus_b2a<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_cetus_magma_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_magma_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_magma_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_magma_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_cetus_momentum_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_cetus_momentum_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_a_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_cetus_momentum_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_cetus_momentum_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_cetus_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_cetus_b_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_magma_bluefin_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_bluefin_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_bluefin_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_bluefin_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_cetus_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_cetus_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_cetus_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_cetus_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7);
    }

    public fun arb2_magma_magma_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg1, swap_magma_b2a<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_magma_magma_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg1, swap_magma_a2b<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_magma_magma_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg1, swap_magma_a2b<T0, T1>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_magma_magma_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg1, arg3, arg4, arg8);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg1, swap_magma_b2a<T1, T0>(arg0, arg2, v0, arg5, arg8), v1, arg6);
    }

    public fun arb2_magma_momentum_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_magma_momentum_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_a2b<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_a_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_magma_momentum_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_momentum_x2y<T0, T1>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_magma_momentum_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_magma_b2a<T0, T1>(arg0, arg2, arg4, arg5, arg9);
        repay_settle_magma_b_cold<T0, T1>(arg0, arg2, swap_momentum_y2x<T1, T0>(arg1, arg3, v0, arg6, arg9, arg10), v1, arg7);
    }

    public fun arb2_momentum_bluefin_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_bluefin_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_bluefin_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_bluefin_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_bluefin_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_bluefin_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_cetus_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_cetus_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_cetus_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_cetus_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_cetus_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_cetus_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_magma_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_magma_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_magma_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_magma_a2b<T0, T1>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_magma_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg9, arg8);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg2, arg4, arg5, arg9, arg10);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg2, swap_magma_b2a<T1, T0>(arg1, arg3, v0, arg6, arg9), v1, arg7, arg10);
    }

    public fun arb2_momentum_momentum_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg1, arg3, arg4, arg8, arg9);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg1, swap_momentum_y2x<T0, T1>(arg0, arg2, v0, arg5, arg8, arg9), v1, arg6, arg9);
    }

    public fun arb2_momentum_momentum_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_momentum_x2y<T0, T1>(arg0, arg1, arg3, arg4, arg8, arg9);
        repay_settle_momentum_x_cold<T0, T1>(arg0, arg1, swap_momentum_x2y<T1, T0>(arg0, arg2, v0, arg5, arg8, arg9), v1, arg6, arg9);
    }

    public fun arb2_momentum_momentum_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg1, arg3, arg4, arg8, arg9);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg1, swap_momentum_x2y<T0, T1>(arg0, arg2, v0, arg5, arg8, arg9), v1, arg6, arg9);
    }

    public fun arb2_momentum_momentum_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_ms(arg8, arg7);
        let (v0, v1) = flash_momentum_y2x<T0, T1>(arg0, arg1, arg3, arg4, arg8, arg9);
        repay_settle_momentum_y_cold<T0, T1>(arg0, arg1, swap_momentum_y2x<T1, T0>(arg0, arg2, v0, arg5, arg8, arg9), v1, arg6, arg9);
    }

    public fun flash_bluefin_a2b<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg4, arg0, arg1, true, true, arg2, arg3);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_bluefin_b2a<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg4, arg0, arg1, false, true, arg2, arg3);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_cetus_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, arg2, arg3, arg4);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_cetus_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, arg2, arg3, arg4);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_dlmm_a2b<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg2: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::flash_swap<T0, T1>(arg2, true, true, arg3, arg0, arg1, arg4, arg5);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_dlmm_b2a<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg2: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::flash_swap<T0, T1>(arg2, false, true, arg3, arg0, arg1, arg4, arg5);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_fullsail_a2b<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::rewarder::RewarderGlobalVault, arg2: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::stats::Stats, arg4: &0xb49be008cf304b1dae7e7ece661b5f1b0e15324bc1422ec8c73b10eb4a6dcb19::price_provider::PriceProvider, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::flash_swap<T0, T1>(arg0, arg1, arg2, true, true, arg5, arg6, arg3, arg4, arg7);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_fullsail_b2a<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::rewarder::RewarderGlobalVault, arg2: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::stats::Stats, arg4: &0xb49be008cf304b1dae7e7ece661b5f1b0e15324bc1422ec8c73b10eb4a6dcb19::price_provider::PriceProvider, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::flash_swap<T0, T1>(arg0, arg1, arg2, false, true, arg5, arg6, arg3, arg4, arg7);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_magma_a2b<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, true, true, arg2, arg3, arg4);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_magma_b2a<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, false, true, arg2, arg3, arg4);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_momentum_x2y<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, true, true, arg2, arg3, arg4, arg0, arg5);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_momentum_y2x<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, false, true, arg2, arg3, arg4, arg0, arg5);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_turbos_a2b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), true, (arg2 as u128), true, arg3, arg4, arg1, arg5);
        0x2::coin::destroy_zero<T0>(v0);
        let v3 = 0x2::coin::into_balance<T1>(v1);
        assert!(0x2::balance::value<T1>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun flash_turbos_b2a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), false, (arg2 as u128), true, arg3, arg4, arg1, arg5);
        0x2::coin::destroy_zero<T1>(v1);
        let v3 = 0x2::coin::into_balance<T0>(v0);
        assert!(0x2::balance::value<T0>(&v3) > 0, 6001);
        (v3, v2)
    }

    public fun repay_settle_bluefin_a_cold<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&arg3), arg4), 0x2::balance::zero<T1>(), arg3);
    }

    public fun repay_settle_bluefin_b_cold<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&arg3), arg4), arg3);
    }

    public fun repay_settle_cetus_a_cold<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3), arg4), 0x2::balance::zero<T1>(), arg3);
    }

    public fun repay_settle_cetus_b_cold<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3), arg4), arg3);
    }

    public fun repay_settle_dlmm_a_cold<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg1: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::repay_flash_swap<T0, T1>(arg1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&arg3), arg4), 0x2::balance::zero<T1>(), arg3, arg0);
    }

    public fun repay_settle_dlmm_b_cold<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg1: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::repay_flash_swap<T0, T1>(arg1, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&arg3), arg4), arg3, arg0);
    }

    public fun repay_settle_fullsail_a_cold<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::swap_pay_amount<T0, T1>(&arg3), arg4), 0x2::balance::zero<T1>(), arg3);
    }

    public fun repay_settle_fullsail_b_cold<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::swap_pay_amount<T0, T1>(&arg3), arg4), arg3);
    }

    public fun repay_settle_magma_a_cold<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&arg3), arg4), 0x2::balance::zero<T1>(), arg3);
    }

    public fun repay_settle_magma_b_cold<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>, arg4: u64) {
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&arg3), arg4), arg3);
    }

    public fun repay_settle_momentum_x_cold<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        let (v0, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, arg3, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, v0, arg4), 0x2::balance::zero<T1>(), arg0, arg5);
    }

    public fun repay_settle_momentum_y_cold<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        let (_, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, arg3, 0x2::balance::zero<T0>(), 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, v1, arg4), arg0, arg5);
    }

    public fun repay_settle_turbos_a_cold<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T0>, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg3);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg2, v2, arg4), arg5), 0x2::coin::zero<T1>(arg5), arg3, arg1);
    }

    public fun repay_settle_turbos_b_cold<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T1>, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg3);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg5), 0x2::coin::from_balance<T1>(0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T1>(arg2, v2, arg4), arg5), arg3, arg1);
    }

    public fun swap_bluefin_a2b<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg4, arg0, arg1, true, true, v0, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg2) >= v5, 6003);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg2);
        v2
    }

    public fun swap_bluefin_b2a<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg4, arg0, arg1, false, true, v0, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg2) >= v5, 6003);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v5), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg2);
        v1
    }

    public fun swap_cetus_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, v0, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg2) >= v5, 6003);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg2);
        v2
    }

    public fun swap_cetus_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, v0, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg2) >= v5, 6003);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v5), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg2);
        v1
    }

    public fun swap_dlmm_a2b<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg2: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg3);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::flash_swap<T0, T1>(arg2, true, true, v0, arg0, arg1, arg4, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg3) >= v5, 6003);
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::repay_flash_swap<T0, T1>(arg2, 0x2::balance::split<T0>(&mut arg3, v5), 0x2::balance::zero<T1>(), v4, arg1);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg3);
        v2
    }

    public fun swap_dlmm_b2a<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg2: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg3);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::flash_swap<T0, T1>(arg2, false, true, v0, arg0, arg1, arg4, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg3) >= v5, 6003);
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::repay_flash_swap<T0, T1>(arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, v5), v4, arg1);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg3);
        v1
    }

    public fun swap_fullsail_a2b<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::rewarder::RewarderGlobalVault, arg2: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::stats::Stats, arg4: &0xb49be008cf304b1dae7e7ece661b5f1b0e15324bc1422ec8c73b10eb4a6dcb19::price_provider::PriceProvider, arg5: 0x2::balance::Balance<T0>, arg6: u128, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg5);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::flash_swap<T0, T1>(arg0, arg1, arg2, true, true, v0, arg6, arg3, arg4, arg7);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let v5 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg5) >= v5, 6003);
        0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::split<T0>(&mut arg5, v5), 0x2::balance::zero<T1>(), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg5);
        v2
    }

    public fun swap_fullsail_b2a<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg1: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::rewarder::RewarderGlobalVault, arg2: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::stats::Stats, arg4: &0xb49be008cf304b1dae7e7ece661b5f1b0e15324bc1422ec8c73b10eb4a6dcb19::price_provider::PriceProvider, arg5: 0x2::balance::Balance<T1>, arg6: u128, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg5);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::flash_swap<T0, T1>(arg0, arg1, arg2, false, true, v0, arg6, arg3, arg4, arg7);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let v5 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg5) >= v5, 6003);
        0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg5, v5), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg5);
        v1
    }

    public fun swap_magma_a2b<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, true, true, v0, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg2) >= v5, 6003);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg2);
        v2
    }

    public fun swap_magma_b2a<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, false, true, v0, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg2) >= v5, 6003);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v5), v4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg2);
        v1
    }

    public fun swap_momentum_x2y<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u128, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, true, true, v0, arg3, arg4, arg0, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let (v5, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(0x2::balance::value<T0>(&arg2) >= v5, 6003);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), arg0, arg5);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg2);
        v2
    }

    public fun swap_momentum_y2x<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, false, true, v0, arg3, arg4, arg0, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let (_, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(0x2::balance::value<T1>(&arg2) >= v6, 6003);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v6), arg0, arg5);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg2);
        v1
    }

    public fun swap_turbos_a2b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T0>, arg3: u128, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), true, (v0 as u128), true, arg3, arg4, arg1, arg5);
        let v4 = v3;
        0x2::coin::destroy_zero<T0>(v1);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(0x2::balance::value<T0>(&arg2) >= v7, 6003);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg2, v7), arg5), 0x2::coin::zero<T1>(arg5), v4, arg1);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(arg2);
        0x2::coin::into_balance<T1>(v2)
    }

    public fun swap_turbos_b2a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 6002);
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), false, (v0 as u128), true, arg3, arg4, arg1, arg5);
        let v4 = v3;
        0x2::coin::destroy_zero<T1>(v2);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(0x2::balance::value<T1>(&arg2) >= v7, 6003);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg5), 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg2, v7), arg5), v4, arg1);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(arg2);
        0x2::coin::into_balance<T0>(v1)
    }

    // decompiled from Move bytecode v7
}

