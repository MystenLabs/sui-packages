module 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::conversion {
    struct RouterWitness has drop {
        dummy_field: bool,
    }

    public fun swap_a_to_b<T0, T1, T2, T3>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, T1, T3> {
        let v0 = RouterWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::start_conversion<T0, T1, T2, T3, RouterWitness>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>>(arg1));
        let v3 = v1;
        let v4 = 0x2::balance::value<T2>(&v3);
        if (v4 == 0) {
            0x2::balance::destroy_zero<T2>(v3);
            return 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, 0x2::balance::zero<T3>())
        };
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T2, T3>(arg2, arg1, true, true, v4, 4295048017, arg3);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T2, T3>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T2>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T2, T3>(arg2, arg1, v3, 0x2::balance::zero<T3>(), v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, v6)
    }

    public fun swap_b_to_a<T0, T1, T2, T3>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, T1, T3> {
        let v0 = RouterWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::start_conversion<T0, T1, T2, T3, RouterWitness>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>>(arg1));
        let v3 = v1;
        let v4 = 0x2::balance::value<T2>(&v3);
        if (v4 == 0) {
            0x2::balance::destroy_zero<T2>(v3);
            return 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, 0x2::balance::zero<T3>())
        };
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T3, T2>(arg2, arg1, false, true, v4, 79226673515401279992447579054, arg3);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T3, T2>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T2>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T3, T2>(arg2, arg1, 0x2::balance::zero<T3>(), v3, v8);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, v5)
    }

    // decompiled from Move bytecode v7
}

