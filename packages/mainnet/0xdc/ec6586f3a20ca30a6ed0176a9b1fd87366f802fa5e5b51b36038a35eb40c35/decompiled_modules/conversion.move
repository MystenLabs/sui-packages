module 0x44361838f279cbeebd0a194174d1bc4ec06cd2c9ffb79be95a44b7da191291b::conversion {
    struct RouterWitness has drop {
        dummy_field: bool,
    }

    struct AutoRouter has drop {
        dummy_field: bool,
    }

    fun a_to_b<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg2, arg1, true, true, v0, 4295048017, arg3);
        let v4 = v3;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4) == v0, 2);
        0x2::balance::destroy_zero<T0>(v1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg2, arg1, arg0, 0x2::balance::zero<T1>(), v4);
        v2
    }

    public fun auto_a_to_b<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T2, T3, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>>(arg1));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, AutoRouter>(v2, &v0, a_to_b<T2, T3>(v1, arg1, arg2, arg3))
    }

    public fun auto_b_to_a<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T2, T3, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>>(arg1));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, AutoRouter>(v2, &v0, b_to_a<T2, T3>(v1, arg1, arg2, arg3))
    }

    fun b_to_a<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg2, arg1, false, true, v0, 79226673515401279992447579054, arg3);
        let v4 = v3;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v4) == v0, 2);
        0x2::balance::destroy_zero<T0>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg2, arg1, 0x2::balance::zero<T1>(), arg0, v4);
        v1
    }

    fun blue_a_to_b<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg3, arg2, arg1, arg0, 0x2::balance::zero<T1>(), true, true, v0, 1, 4295048017);
        complete_swap<T1, T0>(v2, v1)
    }

    fun blue_b_to_a<T0, T1>(arg0: 0x2::balance::Balance<T1>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg3, arg2, arg1, 0x2::balance::zero<T0>(), arg0, false, true, 0x2::balance::value<T1>(&arg0), 1, 79226673515401279992447579054);
        complete_swap<T0, T1>(v0, v1)
    }

    public fun bluefin_buy<T0, T1, T2>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, 0x2::sui::SUI>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, 0x2::sui::SUI, T2, AutoRouter>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, 0x2::sui::SUI>>(arg1));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T2, AutoRouter>(v2, &v0, blue_b_to_a<T2, 0x2::sui::SUI>(v1, arg1, arg2, arg3))
    }

    public fun bluefin_buy_via<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T2>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, 0x2::sui::SUI, T3, AutoRouter>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, AutoRouter>(v2, &v0, blue_b_to_a<T3, T2>(b_to_a<0x2::sui::SUI, T2>(v1, arg1, arg3, arg5), arg2, arg4, arg5))
    }

    public fun bluefin_refund<T0, T1, T2>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, 0x2::sui::SUI>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T2, 0x2::sui::SUI, AutoRouter>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, 0x2::sui::SUI>>(arg1));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, 0x2::sui::SUI, AutoRouter>(v2, &v0, blue_a_to_b<T2, 0x2::sui::SUI>(v1, arg1, arg2, arg3))
    }

    public fun bluefin_refund_via<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T2>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T3, 0x2::sui::SUI, AutoRouter>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, 0x2::sui::SUI, AutoRouter>(v2, &v0, a_to_b<T2, 0x2::sui::SUI>(blue_a_to_b<T3, T2>(v1, arg2, arg4, arg5), arg1, arg3, arg5))
    }

    public fun buy_via_a<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, 0x2::sui::SUI, T3, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, AutoRouter>(v2, &v0, a_to_b<T2, T3>(b_to_a<0x2::sui::SUI, T2>(v1, arg1, arg3, arg4), arg2, arg3, arg4))
    }

    public fun buy_via_b<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, 0x2::sui::SUI, T3, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, AutoRouter>(v2, &v0, b_to_a<T2, T3>(b_to_a<0x2::sui::SUI, T2>(v1, arg1, arg3, arg4), arg2, arg3, arg4))
    }

    fun complete_swap<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T1>(&arg1) == 0 && 0x2::balance::value<T0>(&arg0) > 0, 2);
        0x2::balance::destroy_zero<T1>(arg1);
        arg0
    }

    public fun convert_sale_a_to_b<T0, T1, T2>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T2> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::convert_proceeds<T0, T1, AutoRouter>(arg0, &v0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T2>(v2, a_to_b<T1, T2>(v1, arg2, arg3, arg4))
    }

    public fun convert_sale_b_to_a<T0, T1, T2>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T2> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::convert_proceeds<T0, T1, AutoRouter>(arg0, &v0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T2>(v2, b_to_a<T1, T2>(v1, arg2, arg3, arg4))
    }

    public fun convert_sale_bluefin<T0, T1, T2>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T2> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::convert_proceeds<T0, T1, AutoRouter>(arg0, &v0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T2>(v2, blue_a_to_b<T1, T2>(v1, arg2, arg3, arg4))
    }

    public fun refund_via_a<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T3, 0x2::sui::SUI, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, 0x2::sui::SUI, AutoRouter>(v2, &v0, a_to_b<T2, 0x2::sui::SUI>(b_to_a<T3, T2>(v1, arg2, arg3, arg4), arg1, arg3, arg4))
    }

    public fun refund_via_b<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, 0x2::sui::SUI>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, 0x2::sui::SUI> {
        let v0 = AutoRouter{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T3, 0x2::sui::SUI, AutoRouter>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, 0x2::sui::SUI, AutoRouter>(v2, &v0, a_to_b<T2, 0x2::sui::SUI>(a_to_b<T3, T2>(v1, arg2, arg3, arg4), arg1, arg3, arg4))
    }

    public fun swap_a_to_b<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = RouterWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T2, T3, RouterWitness>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>>(arg1));
        let v3 = v1;
        let v4 = 0x2::balance::value<T2>(&v3);
        if (v4 == 0) {
            0x2::balance::destroy_zero<T2>(v3);
            return 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, 0x2::balance::zero<T3>())
        };
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T2, T3>(arg2, arg1, true, true, v4, 4295048017, arg3);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T2, T3>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T2>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T2, T3>(arg2, arg1, v3, 0x2::balance::zero<T3>(), v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, v6)
    }

    public fun swap_b_to_a<T0, T1, T2, T3>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, T1, T3> {
        let v0 = RouterWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::start_conversion<T0, T1, T2, T3, RouterWitness>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>>(arg1));
        let v3 = v1;
        let v4 = 0x2::balance::value<T2>(&v3);
        if (v4 == 0) {
            0x2::balance::destroy_zero<T2>(v3);
            return 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, 0x2::balance::zero<T3>())
        };
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T3, T2>(arg2, arg1, false, true, v4, 79226673515401279992447579054, arg3);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T3, T2>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T2>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T3, T2>(arg2, arg1, 0x2::balance::zero<T3>(), v3, v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::finish_conversion<T0, T1, T3, RouterWitness>(v2, &v0, v5)
    }

    // decompiled from Move bytecode v7
}

