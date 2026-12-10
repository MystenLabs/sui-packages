module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::bluefin {
    public fun assert_out_of_range<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u32, arg2: u32) {
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::assert_outside(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg0)), arg1, arg2);
    }

    public fun assert_price_within<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u128, arg2: u128) {
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::assert_price_within(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg1, arg2);
    }

    public fun open_at_current_tick<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: u32, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1));
        let (v1, v2) = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::around(v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_spacing<T0, T1>(arg1), arg4);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1);
        let (v4, _, v6) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_liquidity_by_amount(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v2), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0), v3, 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T0>(&arg2), arg5), 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::by_amount_a());
        let v7 = if (v6 <= 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T1>(&arg3), arg6)) {
            v4
        } else {
            let (v8, _, _) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_liquidity_by_amount(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v2), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0), v3, 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::capped(0x2::balance::value<T1>(&arg3), arg6), 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::by_amount_b());
            v8
        };
        assert!(v7 > 0, 1);
        let v11 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, T1>(arg0, arg1, v1, v2, arg8);
        let (_, _, v14, v15) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::add_liquidity<T0, T1>(arg7, arg0, arg1, &mut v11, arg2, arg3, v7);
        0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::opened::emit(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v11), v1, v2, v7);
        (v11, v14, v15)
    }

    public fun open_balanced_at_current_tick<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: u32, arg5: u64, arg6: u128, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        let v1 = 0x2::balance::value<T1>(&arg3);
        let (v2, v3) = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::split::within_value(v0, v1, arg5, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1));
        let v4 = 0x2::balance::split<T0>(&mut arg2, v0 - v2);
        let v5 = 0x2::balance::split<T1>(&mut arg3, v1 - v3);
        let v6 = &mut arg2;
        let v7 = &mut arg3;
        sell_long_side<T0, T1>(arg0, arg1, v6, v7, arg4, arg6, arg7, arg8);
        let (v8, v9, v10) = open_at_current_tick<T0, T1>(arg0, arg1, arg2, arg3, arg4, 18446744073709551615, 18446744073709551615, arg8, arg9);
        0x2::balance::join<T0>(&mut v4, v9);
        0x2::balance::join<T1>(&mut v5, v10);
        (v8, v4, v5)
    }

    fun sell_long_side<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: u32, arg5: u128, arg6: u128, arg7: &0x2::clock::Clock) {
        let v0 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1));
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0x2::balance::value<T0>(arg2);
        let v3 = 0x2::balance::value<T1>(arg3);
        let (v4, v5) = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range::around(v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_spacing<T0, T1>(arg1), arg4);
        let v6 = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::split::reference_a(v2, v3, v1);
        let (v7, v8, v9) = if (v6 == 0) {
            (false, 0, v1)
        } else {
            let (_, _, v12) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_liquidity_by_amount(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v4), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v5), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0), v1, v6, 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity::by_amount_a());
            let (v13, v14) = 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::split::sale(v2, v3, v6, v12, v1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::clmm_math::fee_rate_denominator());
            let v15 = if (v13) {
                arg5
            } else {
                arg6
            };
            if (!0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::split::can_move(v13, v1, v15)) {
                (v13, 0, v15)
            } else {
                (v13, v14, v15)
            }
        };
        if (v8 == 0) {
            return
        };
        let (v16, v17) = if (v7) {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg7, arg0, arg1, 0x2::balance::split<T0>(arg2, v8), 0x2::balance::zero<T1>(), v7, true, v8, 0, v9)
        } else {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg7, arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, v8), v7, true, v8, 0, v9)
        };
        0x2::balance::join<T0>(arg2, v16);
        0x2::balance::join<T1>(arg3, v17);
    }

    // decompiled from Move bytecode v7
}

