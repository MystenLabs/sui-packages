module 0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::bluefin {
    struct BluefinDirectWitness has drop {
        dummy_field: bool,
    }

    public fun buy_a<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BluefinDirectWitness, 0x2::sui::SUI>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: u128, arg4: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0) == 10000, 1);
        let v0 = BluefinDirectWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>>(arg1));
        let (_, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::coin_reserves<T0, 0x2::sui::SUI>(arg1);
        0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::depth::check(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, 0x2::sui::SUI>(arg1), v3, 0x2::balance::value<0x2::sui::SUI>(&v1));
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, 0x2::sui::SUI>(arg4, arg2, arg1, 0x2::balance::zero<T0>(), v1, false, true, 0x2::balance::value<0x2::sui::SUI>(&v1), 1, arg3);
        let v6 = v5;
        assert!(0x2::balance::value<0x2::sui::SUI>(&v6) == 0, 0);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0, &v0, v6, v4);
    }

    public fun buy_b<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BluefinDirectWitness, 0x2::sui::SUI>, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<0x2::sui::SUI, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: u128, arg4: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0) == 10000, 1);
        let v0 = BluefinDirectWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<0x2::sui::SUI, T0>>(arg1));
        let (v2, _) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::coin_reserves<0x2::sui::SUI, T0>(arg1);
        0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::depth::check(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<0x2::sui::SUI, T0>(arg1), v2, 0x2::balance::value<0x2::sui::SUI>(&v1));
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<0x2::sui::SUI, T0>(arg4, arg2, arg1, v1, 0x2::balance::zero<T0>(), true, true, 0x2::balance::value<0x2::sui::SUI>(&v1), 1, arg3);
        let v6 = v4;
        assert!(0x2::balance::value<0x2::sui::SUI>(&v6) == 0, 0);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, BluefinDirectWitness, 0x2::sui::SUI>(arg0, &v0, v6, v5);
    }

    public fun sell_a<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = BluefinDirectWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, BluefinDirectWitness>(arg0, &v0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>>(arg2));
        let v3 = v1;
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, 0x2::sui::SUI>(arg5, arg3, arg2, v3, 0x2::balance::zero<0x2::sui::SUI>(), true, true, 0x2::balance::value<T0>(&v3), 1, arg4);
        let v6 = v4;
        assert!(0x2::balance::value<T0>(&v6) == 0, 0);
        0x2::balance::destroy_zero<T0>(v6);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, v5)
    }

    public fun sell_b<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<0x2::sui::SUI, T0>, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = BluefinDirectWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, BluefinDirectWitness>(arg0, &v0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<0x2::sui::SUI, T0>>(arg2));
        let v3 = v1;
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<0x2::sui::SUI, T0>(arg5, arg3, arg2, 0x2::balance::zero<0x2::sui::SUI>(), v3, false, true, 0x2::balance::value<T0>(&v3), 1, arg4);
        let v6 = v5;
        assert!(0x2::balance::value<T0>(&v6) == 0, 0);
        0x2::balance::destroy_zero<T0>(v6);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, v4)
    }

    // decompiled from Move bytecode v7
}

