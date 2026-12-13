module 0x2d5176f70de538161867a2928b742d3b908d9598f7aca85b5398a11260c9f27::suipump_curve {
    struct PumpWitness has drop {
        dummy_field: bool,
    }

    public fun buy<T0>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, PumpWitness, 0x2::sui::SUI>, arg1: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::authority::PriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, PumpWitness, 0x2::sui::SUI>(arg0) == 10000, 0);
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::buy<T0>(arg1, 0x2::coin::from_balance<0x2::sui::SUI>(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, PumpWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg1)), arg4), 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::min_out<T0, PumpWitness, 0x2::sui::SUI>(arg0), 0x1::option::none<address>(), arg2, arg3, arg4);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, PumpWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::coin::into_balance<0x2::sui::SUI>(v2), 0x2::coin::into_balance<T0>(v1));
    }

    public fun buy_quote<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, PumpWitness, T1>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::authority::QuotePriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, PumpWitness, T1>(arg0) == 10000, 0);
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::buy_v2<T0, T1>(arg1, 0x2::coin::from_balance<T1>(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, PumpWitness, T1>(arg0, &v0, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1)), arg4), 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::min_out<T0, PumpWitness, T1>(arg0), 0x1::option::none<address>(), arg2, arg3, arg4);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, PumpWitness, T1>(arg0, &v0, 0x2::coin::into_balance<T1>(v2), 0x2::coin::into_balance<T0>(v1));
    }

    public fun sell<T0>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg3: &mut 0x2::tx_context::TxContext) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_for_sale<T0, PumpWitness>(arg0, &v0, arg1, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg2));
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, 0x2::sui::SUI>(v2, 0x2::coin::into_balance<0x2::sui::SUI>(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::sell<T0>(arg2, 0x2::coin::from_balance<T0>(v1, arg3), 1, 0x1::option::none<address>(), arg3)))
    }

    public fun sell_quote<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_for_sale<T0, PumpWitness>(arg0, &v0, arg1, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg2));
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, 0x2::coin::into_balance<T1>(0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::sell<T0, T1>(arg2, 0x2::coin::from_balance<T0>(v1, arg3), 1, 0x1::option::none<address>(), arg3)))
    }

    // decompiled from Move bytecode v7
}

