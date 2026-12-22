module 0xf556afea51d8e8c4de5d08c8306418711aba0c82c4e72e72e313a61ec65fdbff::sweeper {
    fun can_sweep(arg0: u128, arg1: u128, arg2: u128, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) : bool {
        if (0x2::clock::timestamp_ms(arg5) > arg4) {
            return false
        };
        if (arg2 <= 4295048016 || arg2 >= 79226673515401279992447579055) {
            return false
        };
        arg3 && arg0 >= arg1 && arg0 > arg2 || arg0 <= arg1 && arg0 < arg2
    }

    public fun finish<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T1>, arg2: address) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(arg0, arg2);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
        if (0x2::balance::value<T1>(&arg1) > 0) {
            0x2::balance::send_funds<T1>(arg1, arg2);
        } else {
            0x2::balance::destroy_zero<T1>(arg1);
        };
    }

    fun sweep_amount<T0, T1>(arg0: &0x2::balance::Balance<T0>, arg1: &0x2::balance::Balance<T1>, arg2: bool, arg3: u64, arg4: u64) : u64 {
        let v0 = if (arg2) {
            0x2::balance::value<T0>(arg0)
        } else {
            0x2::balance::value<T1>(arg1)
        };
        let v1 = if (arg3 == 0 || v0 < arg3) {
            v0
        } else {
            arg3
        };
        if (v1 == 0 || v1 < arg4) {
            0
        } else {
            v1
        }
    }

    public fun sweep_bluefin<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: &0x2::clock::Clock) {
        let v0 = sweep_amount<T0, T1>(arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg7, arg8, arg4, arg9, arg10)) {
            return
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg10, arg0, arg1, arg4, true, v0, arg8);
        let v4 = v3;
        let (v5, v6) = if (arg4) {
            (0x2::balance::split<T0>(arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)))
        };
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, v5, v6, v4);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun sweep_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: &0x2::clock::Clock) {
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1)) {
            return
        };
        let v0 = sweep_amount<T0, T1>(arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), arg7, arg8, arg4, arg9, arg10)) {
            return
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, arg4, true, v0, arg8, arg10);
        let v4 = v3;
        let (v5, v6) = if (arg4) {
            (0x2::balance::split<T0>(arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)))
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, v5, v6, v4);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun sweep_cetus_with_partner<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::partner::Partner, arg3: &mut 0x2::balance::Balance<T0>, arg4: &mut 0x2::balance::Balance<T1>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::clock::Clock) {
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1)) {
            return
        };
        let v0 = sweep_amount<T0, T1>(arg3, arg4, arg5, arg6, arg7);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), arg8, arg9, arg5, arg10, arg11)) {
            return
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap_with_partner<T0, T1>(arg0, arg1, arg2, arg5, true, v0, arg9, arg11);
        let v4 = v3;
        let (v5, v6) = if (arg5) {
            (0x2::balance::split<T0>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)))
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap_with_partner<T0, T1>(arg0, arg1, arg2, v5, v6, v4);
        0x2::balance::join<T0>(arg3, v1);
        0x2::balance::join<T1>(arg4, v2);
    }

    public fun sweep_momentum<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        let v0 = sweep_amount<T0, T1>(arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0), arg7, arg8, arg4, arg9, arg10)) {
            return
        };
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, arg4, true, v0, arg8, arg10, arg1, arg11);
        let v4 = v3;
        let (v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        let v7 = if (v5 > 0) {
            0x2::balance::split<T0>(arg2, v5)
        } else {
            0x2::balance::zero<T0>()
        };
        let v8 = if (v6 > 0) {
            0x2::balance::split<T1>(arg3, v6)
        } else {
            0x2::balance::zero<T1>()
        };
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, v4, v7, v8, arg1, arg11);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun sweep_suidex_v3<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        let v0 = sweep_amount<T0, T1>(arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg0), arg7, arg8, arg4, arg9, arg10)) {
            return
        };
        let (v1, v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, arg4, true, v0, arg8, arg10, arg1, arg11);
        let v4 = v3;
        let (v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v4);
        let v7 = if (v5 > 0) {
            0x2::balance::split<T0>(arg2, v5)
        } else {
            0x2::balance::zero<T0>()
        };
        let v8 = if (v6 > 0) {
            0x2::balance::split<T1>(arg3, v6)
        } else {
            0x2::balance::zero<T1>()
        };
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v4, v7, v8, arg1, arg11);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun sweep_turbos<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = sweep_amount<T0, T1>(arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            return
        };
        if (!can_sweep(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), arg7, arg8, arg4, arg9, arg10)) {
            return
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg11), arg4, (v0 as u128), true, arg8, arg10, arg1, arg11);
        let v4 = v3;
        let (_, v6, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        let (v8, v9) = if (v6) {
            (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(arg2, v7), arg11), 0x2::coin::zero<T1>(arg11))
        } else {
            (0x2::coin::zero<T0>(arg11), 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(arg3, v7), arg11))
        };
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, v8, v9, v4, arg1);
        0x2::balance::join<T0>(arg2, 0x2::coin::into_balance<T0>(v1));
        0x2::balance::join<T1>(arg3, 0x2::coin::into_balance<T1>(v2));
    }

    // decompiled from Move bytecode v7
}

