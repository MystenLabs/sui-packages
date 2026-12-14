module 0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::cetus {
    struct CetusDirectWitness has drop {
        dummy_field: bool,
    }

    public fun buy_a<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusDirectWitness, 0x2::sui::SUI>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: u128, arg4: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0) == 10000, 1);
        let v0 = CetusDirectWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg1));
        let (_, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, 0x2::sui::SUI>(arg1);
        0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::depth::check(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, 0x2::sui::SUI>(arg1), 0x2::balance::value<0x2::sui::SUI>(v3), 0x2::balance::value<0x2::sui::SUI>(&v1));
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x2::sui::SUI>(arg2, arg1, false, true, 0x2::balance::value<0x2::sui::SUI>(&v1), arg3, arg4);
        let v7 = v6;
        0x2::balance::destroy_zero<0x2::sui::SUI>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x2::sui::SUI>(arg2, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<0x2::sui::SUI>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x2::sui::SUI>(&v7)), v7);
        assert!(0x2::balance::value<0x2::sui::SUI>(&v1) == 0, 0);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0, &v0, v1, v4);
    }

    public fun buy_b<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusDirectWitness, 0x2::sui::SUI>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: u128, arg4: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0) == 10000, 1);
        let v0 = CetusDirectWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>>(arg1));
        let (v2, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<0x2::sui::SUI, T0>(arg1);
        0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::depth::check(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<0x2::sui::SUI, T0>(arg1), 0x2::balance::value<0x2::sui::SUI>(v2), 0x2::balance::value<0x2::sui::SUI>(&v1));
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0x2::sui::SUI, T0>(arg2, arg1, true, true, 0x2::balance::value<0x2::sui::SUI>(&v1), arg3, arg4);
        let v7 = v6;
        0x2::balance::destroy_zero<0x2::sui::SUI>(v4);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0x2::sui::SUI, T0>(arg2, arg1, 0x2::balance::split<0x2::sui::SUI>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0x2::sui::SUI, T0>(&v7)), 0x2::balance::zero<T0>(), v7);
        assert!(0x2::balance::value<0x2::sui::SUI>(&v1) == 0, 0);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, CetusDirectWitness, 0x2::sui::SUI>(arg0, &v0, v1, v5);
    }

    public fun sell_a<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = CetusDirectWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, CetusDirectWitness>(arg0, &v0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg2));
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x2::sui::SUI>(arg3, arg2, true, true, v4, arg4, arg5);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x2::sui::SUI>(&v8) == v4, 0);
        0x2::balance::destroy_zero<T0>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x2::sui::SUI>(arg3, arg2, v3, 0x2::balance::zero<0x2::sui::SUI>(), v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, v6)
    }

    public fun sell_b<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = CetusDirectWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, CetusDirectWitness>(arg0, &v0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>>(arg2));
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0x2::sui::SUI, T0>(arg3, arg2, false, true, v4, arg4, arg5);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0x2::sui::SUI, T0>(&v8) == v4, 0);
        0x2::balance::destroy_zero<T0>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0x2::sui::SUI, T0>(arg3, arg2, 0x2::balance::zero<0x2::sui::SUI>(), v3, v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, v5)
    }

    // decompiled from Move bytecode v7
}

