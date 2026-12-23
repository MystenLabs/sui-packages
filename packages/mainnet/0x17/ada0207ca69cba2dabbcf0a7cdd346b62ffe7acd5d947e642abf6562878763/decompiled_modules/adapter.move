module 0x17ada0207ca69cba2dabbcf0a7cdd346b62ffe7acd5d947e642abf6562878763::adapter {
    struct BluefinWitness {
        dummy_field: bool,
    }

    public fun direct_forward<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun direct_reverse<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun first_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun first_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun second_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T1, T2, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun second_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T1>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T2, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let BluefinWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, BluefinWitness, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T1>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    fun swap_forward<T0, T1, T2, T3, T4>(arg0: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg4, arg3, arg0, arg1, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&arg1), 0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T2, T3, T4>(arg2));
        let v2 = v0;
        assert!(0x2::balance::value<T0>(&v2) == 0, 13835058609332944897);
        (v2, v1)
    }

    fun swap_reverse<T0, T1, T2, T3, T4>(arg0: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg4, arg3, arg0, 0x2::balance::zero<T0>(), arg1, false, true, 0x2::balance::value<T1>(&arg1), 0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T2, T3, T4>(arg2));
        let v2 = v1;
        assert!(0x2::balance::value<T1>(&v2) == 0, 13835058673757454337);
        (v2, v0)
    }

    // decompiled from Move bytecode v7
}

