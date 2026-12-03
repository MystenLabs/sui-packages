module 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::bluefin {
    fun begin<T0, T1, T2, T3>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg2: bool, arg3: &0x2::clock::Clock) : (0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::RouteState<T0>, 0x2::balance::Balance<T1>) {
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::begin_hop<T0, T1>(arg0, 0x2::object::id_address<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>>(arg1), arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T2, T3>(arg1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T2, T3>(arg1)), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T2, T3>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T2, T3>(arg1), arg3)
    }

    public fun check_first_pool<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u128, arg2: u32, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::check_first_pool(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg0)), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun swap_a_to_b<T0, T1, T2>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T2> {
        let (v0, v1) = begin<T0, T1, T1, T2>(arg0, arg1, true, arg3);
        let v2 = v1;
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T1, T2>(arg3, arg2, arg1, v2, 0x2::balance::zero<T2>(), true, true, 0x2::balance::value<T1>(&v2), 0, 4295048017);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::destroy_no_refund<T1>(v3);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::end_hop<T0, T2>(v0, v4)
    }

    public fun swap_b_to_a<T0, T1, T2>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T2>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1> {
        let (v0, v1) = begin<T0, T2, T1, T2>(arg0, arg1, false, arg3);
        let v2 = v1;
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T1, T2>(arg3, arg2, arg1, 0x2::balance::zero<T1>(), v2, false, true, 0x2::balance::value<T2>(&v2), 0, 79226673515401279992447579054);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::destroy_no_refund<T2>(v4);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::end_hop<T0, T1>(v0, v3)
    }

    // decompiled from Move bytecode v7
}

