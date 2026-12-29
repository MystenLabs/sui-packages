module 0x74362fc5f521d4f3b33cdcb7c1e1a6dbe8af295d1334ecd070b89b9368a923cc::steamm_cpmm {
    fun destroy_zero_or_abort<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(&arg0) == 0, arg1);
        0x2::coin::destroy_zero<T0>(arg0);
    }

    public fun swap_a2b<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg1: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg2: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg3: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg4: 0x2::balance::Balance<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        let v0 = 0x2::coin::from_balance<T1>(arg4, arg6);
        let v1 = 0x2::coin::zero<T2>(arg6);
        let (v2, v3) = swap_cpmm<T0, T1, T2, T3, T4, T5>(arg0, arg1, arg2, arg3, v0, v1, true, arg5, arg6);
        destroy_zero_or_abort<T1>(v2, 2);
        0x2::coin::into_balance<T2>(v3)
    }

    public fun swap_b2a<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg1: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg2: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg3: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg4: 0x2::balance::Balance<T2>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::coin::zero<T1>(arg6);
        let v1 = 0x2::coin::from_balance<T2>(arg4, arg6);
        let (v2, v3) = swap_cpmm<T0, T1, T2, T3, T4, T5>(arg0, arg1, arg2, arg3, v0, v1, false, arg5, arg6);
        destroy_zero_or_abort<T2>(v3, 2);
        0x2::coin::into_balance<T1>(v2)
    }

    fun swap_cpmm<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg1: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg2: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg3: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg4: 0x2::coin::Coin<T1>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, 0x2::coin::Coin<T2>) {
        let v0 = if (arg6) {
            0x2::coin::value<T1>(&arg4)
        } else {
            0x2::coin::value<T2>(&arg5)
        };
        assert!(v0 > 0, 1);
        let (v1, v2) = if (arg6) {
            (0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T0, T1, T3>(arg1, arg3, &mut arg4, v0, arg7, arg8), 0x2::coin::zero<T4>(arg8))
        } else {
            (0x2::coin::zero<T3>(arg8), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T0, T2, T4>(arg2, arg3, &mut arg5, v0, arg7, arg8))
        };
        let v3 = v2;
        let v4 = v1;
        let v5 = if (arg6) {
            0x2::coin::value<T3>(&v4)
        } else {
            0x2::coin::value<T4>(&v3)
        };
        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T3, T4, T5>(arg0, &mut v4, &mut v3, arg6, v5, 0, arg8);
        let v6 = 0x2::coin::value<T3>(&v4);
        if (v6 > 0) {
            0x2::coin::join<T1>(&mut arg4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T0, T1, T3>(arg1, arg3, &mut v4, v6, arg7, arg8));
        };
        let v7 = 0x2::coin::value<T4>(&v3);
        if (v7 > 0) {
            0x2::coin::join<T2>(&mut arg5, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T0, T2, T4>(arg2, arg3, &mut v3, v7, arg7, arg8));
        };
        destroy_zero_or_abort<T3>(v4, 3);
        destroy_zero_or_abort<T4>(v3, 3);
        (arg4, arg5)
    }

    // decompiled from Move bytecode v7
}

