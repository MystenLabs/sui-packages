module 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::cetus {
    struct CetusWitness has drop {
        dummy_field: bool,
    }

    public fun buy_a<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 1);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated::launch_id<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2)));
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg3, arg2, false, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg3, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5)), v5);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v2);
    }

    public fun buy_b<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, CetusWitness, T1>, arg1: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 1);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated::launch_id<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg2)));
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg3, arg2, true, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg3, arg2, 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v5)), 0x2::balance::zero<T0>(), v5);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v3);
    }

    public fun sell_a<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated::launch_id<T0, T1>(arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3)));
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg3, true, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v8) == v4, 3);
        0x2::balance::destroy_zero<T0>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg3, v3, 0x2::balance::zero<T1>(), v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, v6)
    }

    public fun sell_b<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated::launch_id<T0, T1>(arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3)));
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg4, arg3, false, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v8) == v4, 3);
        0x2::balance::destroy_zero<T0>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg4, arg3, 0x2::balance::zero<T1>(), v3, v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, v5)
    }

    // decompiled from Move bytecode v7
}

