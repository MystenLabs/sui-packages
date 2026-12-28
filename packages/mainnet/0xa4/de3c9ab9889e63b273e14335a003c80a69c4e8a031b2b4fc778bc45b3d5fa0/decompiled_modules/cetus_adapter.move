module 0xa4de3c9ab9889e63b273e14335a003c80a69c4e8a031b2b4fc778bc45b3d5fa0::cetus_adapter {
    struct Cetus has drop {
        dummy_field: bool,
    }

    fun a_to_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, 0x2::balance::value<T0>(&arg2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price(), arg3);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
        (v1, arg2)
    }

    fun b_to_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&arg2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price(), arg3);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), v3);
        (v0, arg2)
    }

    public fun buy_a<T0, T1>(arg0: &mut 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::Igloo<T1>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::BuyOrder<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock) {
        let v0 = Cetus{dummy_field: false};
        let (v1, v2) = 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::begin_buy<T1, T0, Cetus>(arg0, v0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), arg5);
        let (v3, v4) = b_to_a<T0, T1>(arg3, arg4, v1, arg5);
        let v5 = Cetus{dummy_field: false};
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::settle_buy<T1, T0, Cetus>(arg0, v5, v2, v3, v4, arg5);
    }

    public fun buy_b<T0, T1>(arg0: &mut 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::BuyOrder<T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock) {
        let v0 = Cetus{dummy_field: false};
        let (v1, v2) = 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::begin_buy<T0, T1, Cetus>(arg0, v0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), arg5);
        let (v3, v4) = a_to_b<T0, T1>(arg3, arg4, v1, arg5);
        let v5 = Cetus{dummy_field: false};
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::settle_buy<T0, T1, Cetus>(arg0, v5, v2, v3, v4, arg5);
    }

    public fun sell_a<T0, T1>(arg0: &mut 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::Igloo<T1>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::SellOrder<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock) {
        let v0 = Cetus{dummy_field: false};
        let (v1, v2) = 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::begin_sell<T1, T0, Cetus>(arg0, v0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), arg5);
        let (v3, v4) = a_to_b<T0, T1>(arg3, arg4, v1, arg5);
        let v5 = Cetus{dummy_field: false};
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::settle_sell<T1, T0, Cetus>(arg0, v5, v2, v3, v4, arg5);
    }

    public fun sell_b<T0, T1>(arg0: &mut 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::SellOrder<T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock) {
        let v0 = Cetus{dummy_field: false};
        let (v1, v2) = 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::begin_sell<T0, T1, Cetus>(arg0, v0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), arg5);
        let (v3, v4) = b_to_a<T0, T1>(arg3, arg4, v1, arg5);
        let v5 = Cetus{dummy_field: false};
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo::settle_sell<T0, T1, Cetus>(arg0, v5, v2, v3, v4, arg5);
    }

    // decompiled from Move bytecode v7
}

