module 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::bluefin {
    struct BluefinWitness has drop {
        dummy_field: bool,
    }

    public fun buy_a<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, BluefinWitness, T1>, arg1: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, BluefinWitness, T1>(arg0) == 10000, 1);
        let v0 = BluefinWitness{dummy_field: false};
        let v1 = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, BluefinWitness, T1>(arg0, &v0, 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated::launch_id<T0, T1>(arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg2)));
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg5, arg3, arg2, 0x2::balance::zero<T0>(), v1, false, true, 0x2::balance::value<T1>(&v1), 1, arg4);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, BluefinWitness, T1>(arg0, &v0, v3, v2);
    }

    // decompiled from Move bytecode v7
}

