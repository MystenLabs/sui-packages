module 0xa71446944890052ee4bab1ccf8922f4b0baf4616bfacd0bacbc9aa16f2e50b63::migration {
    struct CetusWitness has drop {
        dummy_field: bool,
    }

    struct BluefinWitness has drop {
        dummy_field: bool,
    }

    fun buy_a<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: 0x2::object::ID, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 0);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, arg1);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg3, arg2, false, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg3, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5)), v5);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v2);
    }

    fun buy_b<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: 0x2::object::ID, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 0);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, arg1);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg3, arg2, true, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg3, arg2, 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v5)), 0x2::balance::zero<T0>(), v5);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v3);
    }

    public fun native_cetus_a<T0>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, 0x2::sui::SUI>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::TokenVault<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::pool_id<T0>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg2));
        buy_a<T0, 0x2::sui::SUI>(arg0, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::curve_id<T0>(arg1), arg2, arg3, arg4, arg5);
    }

    public fun quote_bluefin_a<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, BluefinWitness, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::BluefinQVault<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, BluefinWitness, T1>(arg0) == 10000, 0);
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::pool_id<T0, T1>(arg1), 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg2));
        let v0 = BluefinWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, BluefinWitness, T1>(arg0, &v0, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::curve_id<T0, T1>(arg1));
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg5, arg3, arg2, 0x2::balance::zero<T0>(), v1, false, true, 0x2::balance::value<T1>(&v1), 1, arg4);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, BluefinWitness, T1>(arg0, &v0, v3, v2);
    }

    public fun quote_cetus_a<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::pool_id<T0, T1>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2));
        buy_a<T0, T1>(arg0, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::curve_id<T0, T1>(arg1), arg2, arg3, arg4, arg5);
    }

    public fun quote_cetus_b<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::pool_id<T0, T1>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg2));
        buy_b<T0, T1>(arg0, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::curve_id<T0, T1>(arg1), arg2, arg3, arg4, arg5);
    }

    fun require_pool(arg0: 0x2::object::ID, arg1: 0x2::object::ID) {
        assert!(arg0 == arg1, 3);
    }

    fun sell_a<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: 0x2::object::ID, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, arg2);
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg3, true, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v8) == v4, 4);
        0x2::balance::destroy_zero<T0>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg3, v3, 0x2::balance::zero<T1>(), v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, v6)
    }

    public fun sell_native_cetus_a<T0>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::TokenVault<T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, 0x2::sui::SUI> {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::pool_id<T0>(arg2), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg3));
        sell_a<T0, 0x2::sui::SUI>(arg0, arg1, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::graduation::curve_id<T0>(arg2), arg3, arg4, arg5, arg6)
    }

    public fun sell_quote_bluefin_a<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::BluefinQVault<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::pool_id<T0, T1>(arg2), 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg3));
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_bonded_position<T0, BluefinWitness>(arg0, &v0, arg1, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin::curve_id<T0, T1>(arg2));
        let v3 = v1;
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg6, arg4, arg3, v3, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&v3), 1, arg5);
        let v6 = v4;
        assert!(0x2::balance::value<T0>(&v6) == 0, 4);
        0x2::balance::destroy_zero<T0>(v6);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, v5)
    }

    public fun sell_quote_cetus_a<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::pool_id<T0, T1>(arg2), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3));
        sell_a<T0, T1>(arg0, arg1, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::curve_id<T0, T1>(arg2), arg3, arg4, arg5, arg6)
    }

    public fun sell_quote_cetus_b<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        require_pool(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::pool_id<T0, T1>(arg2), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3));
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::curve_id<T0, T1>(arg2));
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg4, arg3, false, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v8) == v4, 4);
        0x2::balance::destroy_zero<T0>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg4, arg3, 0x2::balance::zero<T1>(), v3, v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, v5)
    }

    // decompiled from Move bytecode v7
}

