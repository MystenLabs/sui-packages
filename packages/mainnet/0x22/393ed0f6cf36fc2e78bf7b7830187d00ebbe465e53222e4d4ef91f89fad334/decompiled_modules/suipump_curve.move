module 0x3570d773b745c383814c369af40a9358527d56493d4ce28f06f5d9f7d11b8ed7::suipump_curve {
    struct PumpWitness has drop {
        dummy_field: bool,
    }

    public fun sell<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg3: &mut 0x2::tx_context::TxContext) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, PumpWitness>(arg0, &v0, arg1, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, 0x2::coin::into_balance<0x2::sui::SUI>(0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::sell<T0>(arg2, 0x2::coin::from_balance<T0>(v1, arg3), 1, 0x1::option::none<address>(), arg3)))
    }

    public fun buy<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, 0x2::sui::SUI>, arg1: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::authority::PriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0>(arg0, arg1, arg2, false, arg3, arg4);
    }

    fun buy_and_record<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, 0x2::sui::SUI>, arg1: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::authority::PriceConfig, arg3: bool, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, PumpWitness, 0x2::sui::SUI>(arg0) == 10000, 0);
        let v0 = PumpWitness{dummy_field: false};
        let v1 = if (arg3) {
            0
        } else {
            0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::min_out<T0, PumpWitness, 0x2::sui::SUI>(arg0)
        };
        let (v2, v3) = 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::buy<T0>(arg1, 0x2::coin::from_balance<0x2::sui::SUI>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, PumpWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>>(arg1)), arg5), v1, 0x1::option::none<address>(), arg2, arg4, arg5);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, PumpWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::coin::into_balance<0x2::sui::SUI>(v3), 0x2::coin::into_balance<T0>(v2));
    }

    public fun buy_instant<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, 0x2::sui::SUI>, arg1: &mut 0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::curve::Curve<T0>, arg2: &0x96a8523e464fdb6c1bb267404621cf47fcd3234d168b724b660995a420b439e3::authority::PriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0>(arg0, arg1, arg2, true, arg3, arg4);
    }

    public fun buy_quote<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, T1>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::authority::QuotePriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        buy_quote_and_record<T0, T1>(arg0, arg1, arg2, false, arg3, arg4);
    }

    fun buy_quote_and_record<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, T1>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::authority::QuotePriceConfig, arg3: bool, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, PumpWitness, T1>(arg0) == 10000, 0);
        let v0 = PumpWitness{dummy_field: false};
        let v1 = if (arg3) {
            0
        } else {
            0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::min_out<T0, PumpWitness, T1>(arg0)
        };
        let (v2, v3) = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::buy_v2<T0, T1>(arg1, 0x2::coin::from_balance<T1>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, PumpWitness, T1>(arg0, &v0, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1)), arg5), v1, 0x1::option::none<address>(), arg2, arg4, arg5);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, PumpWitness, T1>(arg0, &v0, 0x2::coin::into_balance<T1>(v3), 0x2::coin::into_balance<T0>(v2));
    }

    public fun buy_quote_instant<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PumpWitness, T1>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::authority::QuotePriceConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        buy_quote_and_record<T0, T1>(arg0, arg1, arg2, true, arg3, arg4);
    }

    public fun sell_quote<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = PumpWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, PumpWitness>(arg0, &v0, arg1, 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, 0x2::coin::into_balance<T1>(0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::sell<T0, T1>(arg2, 0x2::coin::from_balance<T0>(v1, arg3), 1, 0x1::option::none<address>(), arg3)))
    }

    // decompiled from Move bytecode v7
}

