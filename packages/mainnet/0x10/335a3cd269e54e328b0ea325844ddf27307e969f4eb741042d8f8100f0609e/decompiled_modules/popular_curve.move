module 0xa42119312d88f99512e245d864eb79a145a22e65d3dca585eb5e7d121a5088be::popular_curve {
    struct PopularWitness has drop {
        dummy_field: bool,
    }

    public fun buy<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, 0x2::sui::SUI>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0>(arg0, arg1, arg2, arg3, arg4, false, arg5, arg6);
    }

    public fun sell<T0>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg5: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, 0x2::sui::SUI> {
        let v0 = PopularWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, PopularWitness>(arg0, &v0, arg1, 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, 0x2::sui::SUI>(v2, 0x2::coin::into_balance<0x2::sui::SUI>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::sell<T0>(arg2, arg3, arg4, arg5, 0x2::coin::from_balance<T0>(v1, arg7), 1, 0x1::option::none<address>(), arg6, arg7)))
    }

    fun assert_fee(arg0: u64, arg1: u64, arg2: u64) {
        assert!(arg1 <= 0x1::u64::mul_div(arg0, arg2, 10000), 0);
    }

    fun buy_and_record<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, 0x2::sui::SUI>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: bool, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = PopularWitness{dummy_field: false};
        let v1 = 0x2::coin::from_balance<0x2::sui::SUI>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, PopularWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>>(arg1)), arg7);
        let v2 = 0x2::coin::value<0x2::sui::SUI>(&v1);
        assert!(!0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::is_vested<T0>(arg1), 2);
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_buy<T0>(arg1, v2, arg6);
        let v4 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_gross_in(&v3);
        let v5 = if (arg5) {
            0
        } else {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_tokens_out(&v3)
        };
        let v6 = if (v4 > 0) {
            if (v4 <= v2) {
                arg5 || v5 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 1);
        assert_fee(v4, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_fee(&v3), 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, PopularWitness, 0x2::sui::SUI>(arg0));
        let v7 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::buy<T0>(arg1, arg2, arg3, arg4, &mut v1, v2, v5, 0x1::option::none<address>(), arg6, arg7);
        assert!(0x2::coin::value<0x2::sui::SUI>(&v1) == v2 - v4 && (arg5 || 0x2::coin::value<T0>(&v7) == v5), 1);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, PopularWitness, 0x2::sui::SUI>(arg0, &v0, 0x2::coin::into_balance<0x2::sui::SUI>(v1), 0x2::coin::into_balance<T0>(v7));
    }

    public fun buy_instant<T0>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, 0x2::sui::SUI>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::Curve<T0>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0>(arg0, arg1, arg2, arg3, arg4, true, arg5, arg6);
    }

    public fun buy_quote<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        buy_quote_and_record<T0, T1>(arg0, arg1, arg2, arg3, arg4, false, arg5, arg6);
    }

    fun buy_quote_and_record<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: bool, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = PopularWitness{dummy_field: false};
        let v1 = 0x2::coin::from_balance<T1>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, PopularWitness, T1>(arg0, &v0, 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1)), arg7);
        let v2 = 0x2::coin::value<T1>(&v1);
        assert!(!0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_vested<T0, T1>(arg1), 2);
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::quote_buy<T0, T1>(arg1, v2, arg6);
        let v4 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_gross_in(&v3);
        let v5 = if (arg5) {
            0
        } else {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_tokens_out(&v3)
        };
        let v6 = if (v4 > 0) {
            if (v4 <= v2) {
                arg5 || v5 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 1);
        assert_fee(v4, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::quote_fee(&v3), 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, PopularWitness, T1>(arg0));
        let v7 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::buy<T0, T1>(arg1, arg2, arg3, arg4, &mut v1, v2, v5, 0x1::option::none<address>(), arg6, arg7);
        assert!(0x2::coin::value<T1>(&v1) == v2 - v4 && (arg5 || 0x2::coin::value<T0>(&v7) == v5), 1);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, PopularWitness, T1>(arg0, &v0, 0x2::coin::into_balance<T1>(v1), 0x2::coin::into_balance<T0>(v7));
    }

    public fun buy_quote_instant<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, PopularWitness, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        buy_quote_and_record<T0, T1>(arg0, arg1, arg2, arg3, arg4, true, arg5, arg6);
    }

    public fun sell_quote<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg5: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = PopularWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, PopularWitness>(arg0, &v0, arg1, 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, 0x2::coin::into_balance<T1>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::sell<T0, T1>(arg2, arg3, arg4, arg5, 0x2::coin::from_balance<T0>(v1, arg7), 1, 0x1::option::none<address>(), arg6, arg7)))
    }

    // decompiled from Move bytecode v7
}

