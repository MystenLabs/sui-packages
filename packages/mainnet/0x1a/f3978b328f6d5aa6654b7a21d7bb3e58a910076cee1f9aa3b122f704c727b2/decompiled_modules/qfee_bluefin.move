module 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_bluefin {
    public fun buyback_on_bluefin<T0, T1>(arg0: &mut 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::QCurve<T0, T1>, arg1: &0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::config::Config, arg2: &0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qgraduation_bluefin::BluefinQVault<T0, T1>, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qgraduation_bluefin::curve_id<T0, T1>(arg2) == 0x2::object::id<0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::QCurve<T0, T1>>(arg0), 1450);
        assert!(0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qgraduation_bluefin::pool_id<T0, T1>(arg2) == 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg5), 1451);
        0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_modes::prepare_pool_buyback<T0, T1>(arg0, arg1);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg5);
        let v2 = v1 + v1 * 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_modes::sqrt_step_bps() / (10000 as u128);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::max_sqrt_price() - 1;
        let v4 = if (v2 > v3) {
            v3
        } else {
            v2
        };
        let v5 = 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_modes::take_buyback_chunk<T0, T1>(arg0, 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::math::liquidity_b_in(0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qgraduation_bluefin::liquidity<T0, T1>(arg2), v1, v4), v0);
        let v6 = 0x2::balance::value<T1>(&v5);
        let (v7, v8, v9) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg6, arg4, arg5, false, true, v6 - 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::math::mul_div(v6, 0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_modes::buyback_reward_bps(), 10000), v4);
        let v10 = v9;
        let v11 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v10);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v5, v11), v10);
        0x2::balance::destroy_zero<T1>(v8);
        0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qfee_modes::burn_bought<T0, T1>(arg0, arg3, v7, v5, v6, v11, 2, v0, arg7);
    }

    // decompiled from Move bytecode v7
}

