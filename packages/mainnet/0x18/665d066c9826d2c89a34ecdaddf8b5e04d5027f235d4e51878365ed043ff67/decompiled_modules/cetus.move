module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::cetus {
    public fun assert_out_of_range<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: u32, arg2: u32) {
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::assert_outside(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg0)), arg1, arg2);
    }

    public fun assert_price_within<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: u128, arg2: u128) {
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::assert_price_within(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), arg1, arg2);
    }

    public fun open_at_current_tick<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: u32, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1));
        let (v1, v2) = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::around(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg1), arg4);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let (v4, _, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_liquidity_by_amount(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v2), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0), v3, 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T0>(&arg2), arg5), 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::by_amount_a());
        let v7 = if (v6 <= 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T1>(&arg3), arg6)) {
            v4
        } else {
            let (v8, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_liquidity_by_amount(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v2), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0), v3, 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T1>(&arg3), arg6), 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::by_amount_b());
            v8
        };
        assert!(v7 > 0, 1);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg0, arg1, v1, v2, arg8);
        let v12 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg0, arg1, &mut v11, v7, arg7);
        let (v13, v14) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v12);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v13), 0x2::balance::split<T1>(&mut arg3, v14), v12);
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::opened::emit(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v11), v1, v2, v7);
        (v11, arg2, arg3)
    }

    // decompiled from Move bytecode v7
}

