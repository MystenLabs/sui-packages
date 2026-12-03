module 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::momentum {
    public fun check_first_pool<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u128, arg2: u32, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::check_first_pool(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::as_u32(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_index_current<T0, T1>(arg0)), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun begin<T0, T1, T2, T3>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1>, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg2: bool, arg3: &0x2::clock::Clock) : (0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::RouteState<T0>, 0x2::balance::Balance<T1>) {
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::begin_hop<T0, T1>(arg0, 0x2::object::id_address<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>>(arg1), arg2, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T2, T3>(arg1), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::as_u32(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_index_current<T2, T3>(arg1)), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T2, T3>(arg1), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T2, T3>(arg1), arg3)
    }

    public fun swap_a_to_b<T0, T1, T2>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1>, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T2> {
        let (v0, v1) = begin<T0, T1, T1, T2>(arg0, arg1, true, arg3);
        let v2 = v1;
        let v3 = 0x2::balance::value<T1>(&v2);
        let (v4, v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T1, T2>(arg1, true, true, v3, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::min_sqrt_price(), arg3, arg2, arg4);
        let v7 = v6;
        let (v8, v9) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v7);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::expect_exact(v3, v8);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::expect_exact(0, v9);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::destroy_no_refund<T1>(v4);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T1, T2>(arg1, v7, v2, 0x2::balance::zero<T2>(), arg2, arg4);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::end_hop<T0, T2>(v0, v5)
    }

    public fun swap_b_to_a<T0, T1, T2>(arg0: 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T2>, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::Receipt<T0, T1> {
        let (v0, v1) = begin<T0, T2, T1, T2>(arg0, arg1, false, arg3);
        let v2 = v1;
        let v3 = 0x2::balance::value<T2>(&v2);
        let (v4, v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T1, T2>(arg1, false, true, v3, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::max_sqrt_price(), arg3, arg2, arg4);
        let v7 = v6;
        let (v8, v9) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v7);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::expect_exact(0, v8);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::expect_exact(v3, v9);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::destroy_no_refund<T2>(v5);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T1, T2>(arg1, v7, 0x2::balance::zero<T1>(), v2, arg2, arg4);
        0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard::end_hop<T0, T1>(v0, v4)
    }

    // decompiled from Move bytecode v7
}

