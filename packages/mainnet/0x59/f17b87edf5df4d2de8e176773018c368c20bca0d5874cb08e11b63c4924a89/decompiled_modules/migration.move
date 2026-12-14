module 0x3570d773b745c383814c369af40a9358527d56493d4ce28f06f5d9f7d11b8ed7::migration {
    struct CetusWitness has drop {
        dummy_field: bool,
    }

    fun buy_a<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: 0x2::object::ID, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 0);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, arg1);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg3, arg2, false, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg3, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5)), v5);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v2);
    }

    fun buy_b<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: 0x2::object::ID, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, CetusWitness, T1>(arg0) == 10000, 0);
        let v0 = CetusWitness{dummy_field: false};
        let v1 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, CetusWitness, T1>(arg0, &v0, arg1);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg3, arg2, true, true, 0x2::balance::value<T1>(&v1), arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg3, arg2, 0x2::balance::split<T1>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v5)), 0x2::balance::zero<T0>(), v5);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, CetusWitness, T1>(arg0, &v0, v1, v3);
    }

    public fun native_cetus_a<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        require_pool(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::pool_id<T0>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2));
        buy_a<T0, T1>(arg0, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg1), arg2, arg3, arg4, arg5);
    }

    public fun native_cetus_b<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        require_pool(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::pool_id<T0>(arg1), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg2));
        buy_b<T0, T1>(arg0, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg1), arg2, arg3, arg4, arg5);
    }

    public fun quote_cetus_a<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2);
        if (0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::pool_id<T0, T1>(arg1) != 0x1::option::some<0x2::object::ID>(v0)) {
            let v1 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::graduation_pools<T0, T1>(arg1);
            assert!(0x1::vector::contains<0x2::object::ID>(&v1, &v0), 1);
        };
        buy_a<T0, T1>(arg0, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1), arg2, arg3, arg4, arg5);
    }

    public fun quote_cetus_b<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, CetusWitness, T1>, arg1: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: u128, arg5: &0x2::clock::Clock) {
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg2);
        if (0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::pool_id<T0, T1>(arg1) != 0x1::option::some<0x2::object::ID>(v0)) {
            let v1 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::graduation_pools<T0, T1>(arg1);
            assert!(0x1::vector::contains<0x2::object::ID>(&v1, &v0), 1);
        };
        buy_b<T0, T1>(arg0, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1), arg2, arg3, arg4, arg5);
    }

    fun require_pool(arg0: 0x1::option::Option<0x2::object::ID>, arg1: 0x2::object::ID) {
        assert!(arg0 == 0x1::option::some<0x2::object::ID>(arg1), 1);
    }

    fun sell_a<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, arg2);
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg3, true, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T0>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg3, v3, 0x2::balance::zero<T1>(), v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, v6)
    }

    fun sell_b<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = CetusWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_bonded_position<T0, CetusWitness>(arg0, &v0, arg1, arg2);
        let v3 = v1;
        let v4 = 0x2::balance::value<T0>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg4, arg3, false, true, v4, arg5, arg6);
        let v8 = v7;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v8) == v4, 2);
        0x2::balance::destroy_zero<T0>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg4, arg3, 0x2::balance::zero<T1>(), v3, v8);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, v5)
    }

    public fun sell_native_cetus_a<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        require_pool(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::pool_id<T0>(arg2), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3));
        sell_a<T0, T1>(arg0, arg1, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg2), arg3, arg4, arg5, arg6)
    }

    public fun sell_native_cetus_b<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        require_pool(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::pool_id<T0>(arg2), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3));
        sell_b<T0, T1>(arg0, arg1, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg2), arg3, arg4, arg5, arg6)
    }

    public fun sell_quote_cetus_a<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3);
        if (0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::pool_id<T0, T1>(arg2) != 0x1::option::some<0x2::object::ID>(v0)) {
            let v1 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::graduation_pools<T0, T1>(arg2);
            assert!(0x1::vector::contains<0x2::object::ID>(&v1, &v0), 1);
        };
        sell_a<T0, T1>(arg0, arg1, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg2), arg3, arg4, arg5, arg6)
    }

    public fun sell_quote_cetus_b<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: u128, arg6: &0x2::clock::Clock) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3);
        if (0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::pool_id<T0, T1>(arg2) != 0x1::option::some<0x2::object::ID>(v0)) {
            let v1 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::graduation_pools<T0, T1>(arg2);
            assert!(0x1::vector::contains<0x2::object::ID>(&v1, &v0), 1);
        };
        sell_b<T0, T1>(arg0, arg1, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg2), arg3, arg4, arg5, arg6)
    }

    // decompiled from Move bytecode v7
}

