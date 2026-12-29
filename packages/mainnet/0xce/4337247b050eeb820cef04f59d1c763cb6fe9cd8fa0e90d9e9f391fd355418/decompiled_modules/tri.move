module 0xce4337247b050eeb820cef04f59d1c763cb6fe9cd8fa0e90d9e9f391fd355418::tri {
    struct Q has drop {
        inp: vector<u64>,
        cur: vector<u64>,
    }

    public fun new(arg0: vector<u64>) : Q {
        Q{
            inp : arg0,
            cur : arg0,
        }
    }

    public fun bluefin<T0, T1>(arg0: &mut Q, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v1, lim(arg2));
                let v3 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v2) || 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_specified_remaining(&v2) > 0) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun cetus<T0, T1>(arg0: &mut Q, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                let v3 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    fun lim(arg0: bool) : u128 {
        if (arg0) {
            4295048017
        } else {
            79226673515401279992447579054
        }
    }

    public fun magma<T0, T1>(arg0: &mut Q, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        let v1 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::tick_manager<T0, T1>(arg1);
        let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::first_score_for_swap(v1, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_tick_index<T0, T1>(arg1), arg2);
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v3 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v3 > 0) {
                let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1);
                let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1);
                let v6 = v2;
                let v7 = 0;
                while (v3 > 0) {
                    if (0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::is_none(&v6)) {
                        v7 = 0;
                        break
                    };
                    let (v8, v9) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::borrow_tick_for_swap(v1, 0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::borrow(&v6), arg2);
                    v6 = v9;
                    let v10 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::sqrt_price(v8);
                    let (v11, v12, v13, v14) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::clmm_math::compute_swap_step(v4, v10, v5, v3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1), arg2, true);
                    let v15 = v3 - v11;
                    v3 = v15 - v14;
                    v7 = v7 + v12;
                    v4 = v13;
                    if (v13 == v10) {
                        let v16 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::liquidity_net(v8);
                        let v17 = if (0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::is_neg(v16) == arg2) {
                            v5 + 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v16)
                        } else {
                            v5 - 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v16)
                        };
                        v5 = v17;
                        continue
                    };
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v7;
            };
            v0 = v0 + 1;
        };
    }

    public fun mmt<T0, T1>(arg0: &mut Q, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, lim(arg2), v1);
                let v3 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v2) > 0) {
                    0
                } else {
                    0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun mmtb<T0, T1>(arg0: &mut Q, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, lim(arg2), v1);
                let v3 = if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v2) > 0) {
                    0
                } else {
                    0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun pick(arg0: &Q, arg1: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.inp)) {
            let v3 = *0x1::vector::borrow<u64>(&arg0.inp, v0);
            let v4 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v4 > v3 && v4 - v3 > v1) {
                v1 = v4 - v3;
                v2 = v3;
            };
            v0 = v0 + 1;
        };
        assert!(v1 >= arg1 && v1 > 0, 1);
        v2
    }

    public fun turbos<T0, T1, T2>(arg0: &mut Q, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool_fetcher::compute_swap_result<T0, T1, T2>(arg1, arg2, (v1 as u128), true, lim(arg2), arg3, arg4, arg5);
                let v3 = 0x2::bcs::new(0x2::bcs::to_bytes<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::ComputeSwapState>(&v2));
                let v4 = if (arg2) {
                    0x2::bcs::peel_u128(&mut v3)
                } else {
                    0x2::bcs::peel_u128(&mut v3)
                };
                let v5 = if (0x2::bcs::peel_u128(&mut v3) > 0 || v4 > 18446744073709551615) {
                    0
                } else {
                    (v4 as u64)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v5;
            };
            v0 = v0 + 1;
        };
    }

    public fun turbos_out<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), arg1, (arg2 as u128), true, lim(arg1), arg3, arg4, arg5);
        (0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1), v2)
    }

    public fun turbos_pay<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) {
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(arg1, arg5), 0x2::coin::from_balance<T1>(arg2, arg5), arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

