module 0xceae7f8dee1864b61d7c4335449e02a74a0188b60afd3cc322c54ea8d23068c1::steamm {
    public fun quote_obric<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &mut 0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>, arg2: bool, arg3: u64, arg4: u64) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                let v2 = if (v1 == 0) {
                    true
                } else if (arg3 > 0 && v1 < arg3) {
                    true
                } else {
                    arg4 > 0 && v1 > arg4
                };
                if (v2) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v3 = if (arg2) {
                        let (v4, _) = 0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::quote_x_to_y<T0, T1>(arg1, v1);
                        v4
                    } else {
                        let (v6, _) = 0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::quote_y_to_x<T0, T1>(arg1, v1);
                        v6
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, v3);
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_obric_with_pyth<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &mut 0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::state::State, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: bool, arg7: u64, arg8: u64) {
        0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::update_price<T0, T1>(arg1, arg2, arg3, arg4, arg5);
        quote_obric<T0, T1>(arg0, arg1, arg6, arg7, arg8);
    }

    public fun quote_steamm_cpmm_banked<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: bool, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg6 > 0 && v3 < arg6) {
                    true
                } else {
                    arg7 > 0 && v3 > arg7
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg5) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg8)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg8)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::quote_swap<T3, T4, T5>(arg1, v5, arg5);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg5) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg8)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg8)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_cpmm_direct<T0, T1, T2: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>, arg2: bool, arg3: u64, arg4: u64) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg3 > 0 && v3 < arg3) {
                    true
                } else {
                    arg4 > 0 && v3 > arg4
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::quote_swap<T0, T1, T2>(arg1, v3, arg2);
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v5));
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_ll<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u64, arg8: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_lp<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u64, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_pl<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_pp<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::OracleQuoter, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_v2_ll<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u64, arg8: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_v2_lp<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u64, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_v2_pl<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    public fun quote_steamm_omm_v2_pp<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::OracleQuoterV2, T5>(arg1);
        if (v0 == 0 || v1 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 == 0) {
                    true
                } else if (arg11 > 0 && v3 < arg11) {
                    true
                } else {
                    arg12 > 0 && v3 > arg12
                };
                if (v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    let v5 = if (arg10) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, v3, arg13)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, v3, arg13)
                    };
                    if (v5 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                    } else {
                        let v6 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::omm_v2::quote_swap<T0, T1, T2, T3, T4, T5>(arg1, arg2, arg3, arg4, 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg6, arg7, arg13), 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg5, arg8, arg9, arg13), v5, arg10, arg13);
                        let v7 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v6);
                        if (v7 == 0) {
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                        } else {
                            let v8 = if (arg10) {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, v7, arg13)
                            } else {
                                0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, v7, arg13)
                            };
                            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v2, v8);
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
    }

    // decompiled from Move bytecode v6
}

