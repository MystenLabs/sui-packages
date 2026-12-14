module 0x44361838f279cbeebd0a194174d1bc4ec06cd2c9ffb79be95a44b7da191291b::bluefin {
    struct BluefinWitness has drop {
        dummy_field: bool,
    }

    public fun buy_a<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BluefinWitness, T1>, arg1: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, BluefinWitness, T1>(arg0) == 10000, 1);
        let v0 = BluefinWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, BluefinWitness, T1>(arg0, &v0, 0x44361838f279cbeebd0a194174d1bc4ec06cd2c9ffb79be95a44b7da191291b::migrated::launch_id<T0, T1>(arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg2)));
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg5, arg3, arg2, 0x2::balance::zero<T0>(), v1, false, true, 0x2::balance::value<T1>(&v1), 1, arg4);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, BluefinWitness, T1>(arg0, &v0, v3, v2);
    }

    public fun sell_a<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = BluefinWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_bonded_position<T0, BluefinWitness>(arg0, &v0, arg1, 0x44361838f279cbeebd0a194174d1bc4ec06cd2c9ffb79be95a44b7da191291b::migrated::launch_id<T0, T1>(arg2, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg3)));
        let v3 = v1;
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg6, arg4, arg3, v3, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&v3), 1, arg5);
        let v6 = v4;
        assert!(0x2::balance::value<T0>(&v6) == 0, 3);
        0x2::balance::destroy_zero<T0>(v6);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, v5)
    }

    // decompiled from Move bytecode v7
}

