module 0x5f157f095c5136bf6dcb1c9e7b6db69cefd817160b333631e92466de0a87576a::adapter {
    struct MomentumWitness {
        dummy_field: bool,
    }

    public fun direct_forward<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun direct_reverse<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun first_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun first_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun second_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T1, T2, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun second_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T1>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = MomentumWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T1>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T2, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4, arg5);
        let MomentumWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, MomentumWitness, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T1>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    fun swap_forward<T0, T1, T2, T3, T4>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, true, true, v0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T2, T3, T4>(arg2), arg4, arg3, arg5);
        let v4 = v3;
        let (v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(v5 == v0 && v6 == 0, 13835058665167519745);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, v4, arg1, 0x2::balance::zero<T1>(), arg3, arg5);
        (v1, v2)
    }

    fun swap_reverse<T0, T1, T2, T3, T4>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T1>(&arg1);
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, false, true, v0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T2, T3, T4>(arg2), arg4, arg3, arg5);
        let v4 = v3;
        let (v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(v6 == v0 && v5 == 0, 13835058742476931073);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, v4, 0x2::balance::zero<T0>(), arg1, arg3, arg5);
        (v2, v1)
    }

    // decompiled from Move bytecode v7
}

