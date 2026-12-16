module 0x9ff96384ff58c815f1eb03d6605ebbb2b868834db23ed717b2c78d735a3d0dbe::bluefin_leg {
    public fun a2b<T0, T1>(arg0: 0x1::option::Option<0x2::coin::Coin<T0>>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u128, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x2::coin::Coin<T1>> {
        assert!(arg1, 18831);
        if (0x1::option::is_none<0x2::coin::Coin<T0>>(&arg0)) {
            0x1::option::destroy_none<0x2::coin::Coin<T0>>(arg0);
            return 0x1::option::none<0x2::coin::Coin<T1>>()
        };
        let v0 = 0x1::option::destroy_some<0x2::coin::Coin<T0>>(arg0);
        let v1 = 0x2::coin::value<T0>(&v0);
        assert!(v1 > 0, 18832);
        assert!(arg4 > 0, 18833);
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::gateway::route_swap<T0, T1>(arg5, arg2, arg3, v0, 0x2::coin::zero<T1>(arg6), true, true, false, v1, 0, arg4, arg6);
        0x2::coin::destroy_zero<T0>(v2);
        0x1::option::some<0x2::coin::Coin<T1>>(v3)
    }

    public fun b2a<T0, T1>(arg0: 0x1::option::Option<0x2::coin::Coin<T1>>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u128, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x2::coin::Coin<T0>> {
        assert!(!arg1, 18831);
        if (0x1::option::is_none<0x2::coin::Coin<T1>>(&arg0)) {
            0x1::option::destroy_none<0x2::coin::Coin<T1>>(arg0);
            return 0x1::option::none<0x2::coin::Coin<T0>>()
        };
        let v0 = 0x1::option::destroy_some<0x2::coin::Coin<T1>>(arg0);
        let v1 = 0x2::coin::value<T1>(&v0);
        assert!(v1 > 0, 18832);
        assert!(arg4 > 0, 18833);
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::gateway::route_swap<T0, T1>(arg5, arg2, arg3, 0x2::coin::zero<T0>(arg6), v0, false, true, false, v1, 0, arg4, arg6);
        0x2::coin::destroy_zero<T1>(v3);
        0x1::option::some<0x2::coin::Coin<T0>>(v2)
    }

    // decompiled from Move bytecode v7
}

