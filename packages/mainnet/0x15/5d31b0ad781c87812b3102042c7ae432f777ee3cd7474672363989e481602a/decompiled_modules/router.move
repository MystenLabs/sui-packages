module 0x155d31b0ad781c87812b3102042c7ae432f777ee3cd7474672363989e481602a::router {
    struct FrostFiRouterWrapper has store, key {
        id: 0x2::object::UID,
    }

    public fun authorize(arg0: &0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::admin::AdminCap, arg1: &mut FrostFiRouterWrapper) {
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::admin::authorize(arg0, &mut arg1.id);
    }

    public fun deauthorize(arg0: &0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::admin::AdminCap, arg1: &mut FrostFiRouterWrapper) {
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::admin::deauthorize(arg0, &mut arg1.id);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = FrostFiRouterWrapper{id: 0x2::object::new(arg0)};
        0x2::transfer::share_object<FrostFiRouterWrapper>(v0);
    }

    fun return_remainder<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) != 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg1), 0x2::tx_context::sender(arg1));
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun swap_a2b_w1<T0, T1, T2, T3>(arg0: &mut FrostFiRouterWrapper, arg1: &mut 0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::RouterSwapCapExtended<T0, 0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::WrapperDataV1<T1>>, arg2: 0x2::balance::Balance<T2>, arg3: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg4: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T2, T3>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T3> {
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::assert_expected_balance_in_w1<T0, T1, T2>(arg1, &arg2);
        let (v0, v1) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::swap<T2, T3>(arg3, arg4, arg2, 0x2::balance::zero<T3>(), true, true, 0x2::balance::value<T2>(&arg2), 0, 4295048016, arg5);
        let v2 = v1;
        return_remainder<T2>(v0, arg6);
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::update_path_metadata_w1<T0, T1, T3>(arg1, &arg0.id, 0x2::balance::value<T3>(&v2));
        v2
    }

    public fun swap_b2a_w1<T0, T1, T2, T3>(arg0: &mut FrostFiRouterWrapper, arg1: &mut 0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::RouterSwapCapExtended<T0, 0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::WrapperDataV1<T1>>, arg2: 0x2::balance::Balance<T2>, arg3: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg4: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T3, T2>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T3> {
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::assert_expected_balance_in_w1<T0, T1, T2>(arg1, &arg2);
        let (v0, v1) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::swap<T3, T2>(arg3, arg4, 0x2::balance::zero<T3>(), arg2, false, true, 0x2::balance::value<T2>(&arg2), 0, 79226673515401279992447579055, arg5);
        let v2 = v0;
        return_remainder<T2>(v1, arg6);
        0xe5099fcd45747074d0ef5eabce07a9bd1c3b0c1862435bf2a09c3a81e0604373::router::update_path_metadata_w1<T0, T1, T3>(arg1, &arg0.id, 0x2::balance::value<T3>(&v2));
        v2
    }

    // decompiled from Move bytecode v7
}

