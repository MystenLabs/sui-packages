module 0x7f759a2081690a83bce51c818572fc5c8a1483de2a8d12ddffb34234ca8de6ad::loop_wipe {
    public fun assert_diluted_repay<T0, T1>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T1>, arg1: 0x2::object::ID, arg2: u128, arg3: u64, arg4: &0x2::clock::Clock) {
        assert!(0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::calc_repay_by_shares<T0, T1>(arg0, arg1, arg2, arg4) <= arg3, 1002);
    }

    public fun assert_min_coin_value<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(arg0) >= arg1, 1003);
    }

    public fun bluefin_wipe_x<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T0>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = 0x2::coin::balance_mut<T0>(arg8);
        let v1 = 0;
        while (v1 < arg10) {
            let (v2, v3, v4) = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::bluefin_spot::reduce_v2<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 1, arg9);
            let v5 = v4;
            0x2::balance::join<T0>(v0, v2);
            0x2::balance::destroy_zero<T1>(v3);
            let v6 = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_calc_repay_amt_x<T0, T2, T3>(&v5, arg4, arg9);
            if (v6 == 0) {
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_x<T0, T2, T3>(&mut v5, arg4, 0x2::balance::zero<T0>(), arg9);
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
                break
            };
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_x<T0, T2, T3>(&mut v5, arg4, 0x2::balance::split<T0>(v0, v6), arg9);
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
            v1 = v1 + 1;
        };
        v1
    }

    public fun bluefin_wipe_x_to_zero_guarded<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T0>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = bluefin_wipe_x<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 + 1);
        assert!(v0 <= arg10, 1001);
        v0
    }

    public fun bluefin_wipe_y<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T1>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = 0x2::coin::balance_mut<T1>(arg8);
        let v1 = 0;
        while (v1 < arg10) {
            let (v2, v3, v4) = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::bluefin_spot::reduce_v2<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 1, arg9);
            let v5 = v4;
            0x2::balance::destroy_zero<T0>(v2);
            0x2::balance::join<T1>(v0, v3);
            let v6 = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_calc_repay_amt_y<T1, T2, T3>(&v5, arg5, arg9);
            if (v6 == 0) {
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_y<T1, T2, T3>(&mut v5, arg5, 0x2::balance::zero<T1>(), arg9);
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
                break
            };
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_y<T1, T2, T3>(&mut v5, arg5, 0x2::balance::split<T1>(v0, v6), arg9);
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
            v1 = v1 + 1;
        };
        v1
    }

    public fun bluefin_wipe_y_to_zero_guarded<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T1>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = bluefin_wipe_y<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 + 1);
        assert!(v0 <= arg10, 1001);
        v0
    }

    public fun cetus_wipe_x<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T0>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = 0x2::coin::balance_mut<T0>(arg8);
        let v1 = 0;
        while (v1 < arg10) {
            let (v2, v3, v4) = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::cetus::reduce_v2<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 1, arg9);
            let v5 = v4;
            0x2::balance::join<T0>(v0, v2);
            0x2::balance::destroy_zero<T1>(v3);
            let v6 = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_calc_repay_amt_x<T0, T2, T3>(&v5, arg4, arg9);
            if (v6 == 0) {
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_x<T0, T2, T3>(&mut v5, arg4, 0x2::balance::zero<T0>(), arg9);
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
                break
            };
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_x<T0, T2, T3>(&mut v5, arg4, 0x2::balance::split<T0>(v0, v6), arg9);
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
            v1 = v1 + 1;
        };
        v1
    }

    public fun cetus_wipe_x_to_zero_guarded<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T0>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = cetus_wipe_x<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 + 1);
        assert!(v0 <= arg10, 1001);
        v0
    }

    public fun cetus_wipe_y<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T1>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = 0x2::coin::balance_mut<T1>(arg8);
        let v1 = 0;
        while (v1 < arg10) {
            let (v2, v3, v4) = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::cetus::reduce_v2<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 1, arg9);
            let v5 = v4;
            0x2::balance::destroy_zero<T0>(v2);
            0x2::balance::join<T1>(v0, v3);
            let v6 = 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_calc_repay_amt_y<T1, T2, T3>(&v5, arg5, arg9);
            if (v6 == 0) {
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_y<T1, T2, T3>(&mut v5, arg5, 0x2::balance::zero<T1>(), arg9);
                0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
                break
            };
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::reduction_ticket_repay_y<T1, T2, T3>(&mut v5, arg5, 0x2::balance::split<T1>(v0, v6), arg9);
            0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::destroy_reduction_ticket<T2, T3>(v5);
            v1 = v1 + 1;
        };
        v1
    }

    public fun cetus_wipe_y_to_zero_guarded<T0, T1, T2, T3>(arg0: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::Position<T0, T1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg1: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionConfig, arg2: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::position_core_clmm::PositionCap, arg3: &0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::oracle_price::PriceCollection, arg4: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T0, T2>, arg5: &mut 0x51e0ccce48f0763f98f1cb4856847c2e1531adacada99cdd7626ab999db57523::supply_pool::SupplyPool<T1, T3>, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg8: &mut 0x2::coin::Coin<T1>, arg9: &0x2::clock::Clock, arg10: u64) : u64 {
        let v0 = cetus_wipe_y<T0, T1, T2, T3>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 + 1);
        assert!(v0 <= arg10, 1001);
        v0
    }

    // decompiled from Move bytecode v7
}

