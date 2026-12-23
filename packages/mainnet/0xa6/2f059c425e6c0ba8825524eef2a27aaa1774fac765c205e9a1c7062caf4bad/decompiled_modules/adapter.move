module 0xa62f059c425e6c0ba8825524eef2a27aaa1774fac765c205e9a1c7062caf4bad::adapter {
    struct TurbosWitness {
        dummy_field: bool,
    }

    public fun direct_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T2, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun direct_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T2, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun first_forward<T0, T1, T2, T3>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T3>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T3>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T3, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T3>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun first_reverse<T0, T1, T2, T3>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T3>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T3>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T3, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T3>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun second_forward<T0, T1, T2, T3>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T1, T2, T3, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun second_reverse<T0, T1, T2, T3>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T1, T3>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = TurbosWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T1, T3>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T2, T1, T3, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let TurbosWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, TurbosWitness, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T1, T3>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    fun swap_forward<T0, T1, T2, T3, T4, T5>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T0>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T3, T4, T5>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), true, (v0 as u128), true, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T3, T4, T5>(arg2), arg4, arg3, arg5);
        let v4 = v3;
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(v7 == v0, 13835058647987650561);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(arg1, arg5), 0x2::coin::zero<T1>(arg5), v4, arg3);
        (0x2::coin::into_balance<T0>(v1), 0x2::coin::into_balance<T1>(v2))
    }

    fun swap_reverse<T0, T1, T2, T3, T4, T5>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T1>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T3, T4, T5>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T1>(&arg1);
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg5), false, (v0 as u128), true, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T3, T4, T5>(arg2), arg4, arg3, arg5);
        let v4 = v3;
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(v7 == v0, 13835058729592029185);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg5), 0x2::coin::from_balance<T1>(arg1, arg5), v4, arg3);
        (0x2::coin::into_balance<T1>(v2), 0x2::coin::into_balance<T0>(v1))
    }

    // decompiled from Move bytecode v7
}

