module 0x9ff96384ff58c815f1eb03d6605ebbb2b868834db23ed717b2c78d735a3d0dbe::leg {
    public fun a2b<T0, T1>(arg0: 0x1::option::Option<0x2::coin::Coin<T0>>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::partner::Partner, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x2::coin::Coin<T1>> {
        assert!(arg1, 18811);
        if (0x1::option::is_none<0x2::coin::Coin<T0>>(&arg0)) {
            0x1::option::destroy_none<0x2::coin::Coin<T0>>(arg0);
            return 0x1::option::none<0x2::coin::Coin<T1>>()
        };
        let v0 = 0x1::option::destroy_some<0x2::coin::Coin<T0>>(arg0);
        let v1 = 0x2::coin::value<T0>(&v0);
        assert!(v1 > 0, 18812);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap_with_partner<T0, T1>(arg2, arg3, arg4, true, true, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price(), arg5);
        let v5 = v4;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5) == v1, 18813);
        0x2::balance::destroy_zero<T0>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap_with_partner<T0, T1>(arg2, arg3, arg4, 0x2::coin::into_balance<T0>(v0), 0x2::balance::zero<T1>(), v5);
        0x1::option::some<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v3, arg6))
    }

    public fun b2a<T0, T1>(arg0: 0x1::option::Option<0x2::coin::Coin<T1>>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::partner::Partner, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x2::coin::Coin<T0>> {
        assert!(!arg1, 18811);
        if (0x1::option::is_none<0x2::coin::Coin<T1>>(&arg0)) {
            0x1::option::destroy_none<0x2::coin::Coin<T1>>(arg0);
            return 0x1::option::none<0x2::coin::Coin<T0>>()
        };
        let v0 = 0x1::option::destroy_some<0x2::coin::Coin<T1>>(arg0);
        let v1 = 0x2::coin::value<T1>(&v0);
        assert!(v1 > 0, 18812);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap_with_partner<T0, T1>(arg2, arg3, arg4, false, true, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price(), arg5);
        let v5 = v4;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5) == v1, 18813);
        0x2::balance::destroy_zero<T1>(v3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap_with_partner<T0, T1>(arg2, arg3, arg4, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<T1>(v0), v5);
        0x1::option::some<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v2, arg6))
    }

    // decompiled from Move bytecode v7
}

