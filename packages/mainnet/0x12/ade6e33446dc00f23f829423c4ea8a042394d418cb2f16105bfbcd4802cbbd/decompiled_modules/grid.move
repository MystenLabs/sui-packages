module 0x12ade6e33446dc00f23f829423c4ea8a042394d418cb2f16105bfbcd4802cbbd::grid {
    struct Grid has drop {
        inputs: vector<u64>,
        outputs: vector<u64>,
        hops: u64,
    }

    struct Selected has copy, drop {
        input: u64,
        alternate: bool,
        gain: u64,
    }

    struct Race has drop {
        n: u64,
        winner: u64,
        input: u64,
        gain: u64,
    }

    struct Chosen has copy, drop {
        count: u64,
        winner: u64,
        input: u64,
        gain: u64,
    }

    public fun aftermath<T0, T1, T2>(arg0: &mut Grid, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                *v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, *v2);
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    fun best_of(arg0: &Grid) : (u64, u64) {
        assert!(arg0.hops >= 2 && arg0.hops <= 4, 3);
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&arg0.inputs)) {
            let v3 = *0x1::vector::borrow<u64>(&arg0.inputs, v2);
            let v4 = *0x1::vector::borrow<u64>(&arg0.outputs, v2);
            if (v4 > v3 && v4 - v3 > v1) {
                v0 = v3;
                v1 = v4 - v3;
            };
            v2 = v2 + 1;
        };
        (v0, v1)
    }

    public fun bf_a<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: bool, arg5: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T1> {
        let v0 = if (arg4) {
            arg3
        } else {
            arg2
        };
        let (v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, v0, arg5, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&arg5), 0, 4295048017);
        0x2::balance::destroy_zero<T0>(v1);
        v2
    }

    public fun bf_a_st0<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T2, T3, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T2>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T3>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T0>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T0>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T0, T2>(arg4, arg6, &mut v0, 0x2::balance::value<T0>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T0>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T2, T3, T5>(arg3, &mut v1, &mut v2, true, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T1>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T1, T3>(arg5, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, arg2, arg8, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&arg8), 0, 4295048017);
        0x2::balance::destroy_zero<T0>(v3);
        v4
    }

    public fun bf_a_st1<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T2, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T3>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T2>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T0>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T0>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T0, T2>(arg5, arg6, &mut v0, 0x2::balance::value<T0>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T0>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T3, T2, T5>(arg3, &mut v2, &mut v1, false, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T1>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T1, T3>(arg4, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, arg2, arg8, 0x2::balance::zero<T1>(), true, true, 0x2::balance::value<T0>(&arg8), 0, 4295048017);
        0x2::balance::destroy_zero<T0>(v3);
        v4
    }

    public fun bf_b<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: bool, arg5: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T0> {
        let v0 = if (arg4) {
            arg3
        } else {
            arg2
        };
        let (v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, v0, 0x2::balance::zero<T0>(), arg5, false, true, 0x2::balance::value<T1>(&arg5), 0, 79226673515401279992447579054);
        0x2::balance::destroy_zero<T1>(v2);
        v1
    }

    public fun bf_b_st0<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T2, T3, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T2>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T3>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T1>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T1>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T1, T2>(arg4, arg6, &mut v0, 0x2::balance::value<T1>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T1>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T2, T3, T5>(arg3, &mut v1, &mut v2, true, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T0>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T0, T3>(arg5, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), arg8, false, true, 0x2::balance::value<T1>(&arg8), 0, 79226673515401279992447579054);
        0x2::balance::destroy_zero<T1>(v4);
        v3
    }

    public fun bf_b_st1<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T2, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T3>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T2>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T1>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T1>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T1, T2>(arg5, arg6, &mut v0, 0x2::balance::value<T1>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T1>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T3, T2, T5>(arg3, &mut v2, &mut v1, false, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T0>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T0, T3>(arg4, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), arg8, false, true, 0x2::balance::value<T1>(&arg8), 0, 79226673515401279992447579054);
        0x2::balance::destroy_zero<T1>(v4);
        v3
    }

    public fun bfa<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = bfax<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T0>(bfay<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun bfax<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, 0x2::balance::Balance<T1>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(), 0x2::balance::zero<T1>())
        };
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg0, arg1, arg2, true, true, arg5, 4295048017);
        0x2::balance::destroy_zero<T0>(v0);
        (0x1::option::some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(v2), v1)
    }

    public fun bfay<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(&arg3)) {
            0x1::option::destroy_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
            0x2::balance::destroy_zero<T0>(arg4);
            return 0x2::balance::zero<T0>()
        };
        let v0 = 0x1::option::destroy_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v0)), 0x2::balance::zero<T1>(), v0);
        arg4
    }

    public fun bfb<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2) = bfbx<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T1>(bfby<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun bfbx<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, 0x2::balance::Balance<T0>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(), 0x2::balance::zero<T0>())
        };
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg0, arg1, arg2, false, true, arg5, 79226673515401279992447579054);
        0x2::balance::destroy_zero<T1>(v1);
        (0x1::option::some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(v2), v0)
    }

    public fun bfby<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(&arg3)) {
            0x1::option::destroy_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
            0x2::balance::destroy_zero<T1>(arg4);
            return 0x2::balance::zero<T1>()
        };
        let v0 = 0x1::option::destroy_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v0)), v0);
        arg4
    }

    public fun bluefin<T0, T1>(arg0: &mut Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, *v2, arg3);
                let v4 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v3)) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun book<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = if (arg2) {
                    *v2
                } else {
                    0
                };
                let v4 = if (arg2) {
                    0
                } else {
                    *v2
                };
                let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, v3, v4, arg3);
                let v8 = if (arg2) {
                    v6
                } else {
                    v5
                };
                *v2 = v8;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun book_deep<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock, arg4: u64) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = if (arg2) {
                    *v2
                } else {
                    0
                };
                let v4 = if (arg2) {
                    0
                } else {
                    *v2
                };
                let (v5, v6, v7) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v3, v4, arg3);
                let v8 = if (v7 > arg4) {
                    0
                } else if (arg2) {
                    v6
                } else {
                    v5
                };
                *v2 = v8;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun ca<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = cax<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T0>(cay<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun cax<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, 0x2::balance::Balance<T1>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(), 0x2::balance::zero<T1>())
        };
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, true, arg5, 4295048017, arg0);
        0x2::balance::destroy_zero<T0>(v0);
        (0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(v2), v1)
    }

    public fun cay<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(&arg3)) {
            0x1::option::destroy_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
            0x2::balance::destroy_zero<T0>(arg4);
            return 0x2::balance::zero<T0>()
        };
        let v0 = 0x1::option::destroy_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v0)), 0x2::balance::zero<T1>(), v0);
        arg4
    }

    public fun cb<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2) = cbx<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T1>(cby<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun cbx<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, 0x2::balance::Balance<T0>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(), 0x2::balance::zero<T0>())
        };
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, arg5, 79226673515401279992447579054, arg0);
        0x2::balance::destroy_zero<T1>(v1);
        (0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(v2), v0)
    }

    public fun cby<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(&arg3)) {
            0x1::option::destroy_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
            0x2::balance::destroy_zero<T1>(arg4);
            return 0x2::balance::zero<T1>()
        };
        let v0 = 0x1::option::destroy_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v0)), v0);
        arg4
    }

    public fun ce_a<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: bool, arg5: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T1> {
        let v0 = if (arg4) {
            arg3
        } else {
            arg2
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, v0, true, true, 0x2::balance::value<T0>(&arg5), 4295048017, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, v0, arg5, 0x2::balance::zero<T1>(), v3);
        0x2::balance::destroy_zero<T0>(v1);
        v2
    }

    public fun ce_a_st0<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T2, T3, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T2>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T3>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T0>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T0>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T0, T2>(arg4, arg6, &mut v0, 0x2::balance::value<T0>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T0>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T2, T3, T5>(arg3, &mut v1, &mut v2, true, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T1>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T1, T3>(arg5, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, true, 0x2::balance::value<T0>(&arg8), 4295048017, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, arg8, 0x2::balance::zero<T1>(), v5);
        0x2::balance::destroy_zero<T0>(v3);
        v4
    }

    public fun ce_a_st1<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T2, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T3>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T2>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T0>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T0>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T0, T2>(arg5, arg6, &mut v0, 0x2::balance::value<T0>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T0>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T3, T2, T5>(arg3, &mut v2, &mut v1, false, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T1>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T1, T3>(arg4, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, true, 0x2::balance::value<T0>(&arg8), 4295048017, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, arg8, 0x2::balance::zero<T1>(), v5);
        0x2::balance::destroy_zero<T0>(v3);
        v4
    }

    public fun ce_b<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: bool, arg5: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T0> {
        let v0 = if (arg4) {
            arg3
        } else {
            arg2
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, v0, false, true, 0x2::balance::value<T1>(&arg5), 79226673515401279992447579054, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, v0, 0x2::balance::zero<T0>(), arg5, v3);
        0x2::balance::destroy_zero<T1>(v2);
        v1
    }

    public fun ce_b_st0<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T2, T3, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T2>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T3>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T1>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T1>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T1, T2>(arg4, arg6, &mut v0, 0x2::balance::value<T1>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T1>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T2, T3, T5>(arg3, &mut v1, &mut v2, true, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T0>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T0, T3>(arg5, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, 0x2::balance::value<T1>(&arg8), 79226673515401279992447579054, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), arg8, v5);
        0x2::balance::destroy_zero<T1>(v4);
        v3
    }

    public fun ce_b_st1<T0, T1, T2, T3, T4, T5: drop>(arg0: &0x2::clock::Clock, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T2, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg4: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T3>, arg5: &mut 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T2>, arg6: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg7: bool, arg8: 0x2::balance::Balance<T1>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg7) {
            let v0 = 0x2::coin::from_balance<T1>(arg8, arg9);
            let v1 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::mint_btokens<T4, T1, T2>(arg5, arg6, &mut v0, 0x2::balance::value<T1>(&arg8), arg0, arg9);
            0x2::coin::destroy_zero<T1>(v0);
            let v2 = 0x2::coin::zero<T3>(arg9);
            0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::swap<T3, T2, T5>(arg3, &mut v2, &mut v1, false, 0x2::coin::value<T2>(&v1), 0, arg9);
            0x2::coin::destroy_zero<T2>(v1);
            0x2::coin::destroy_zero<T3>(v2);
            return 0x2::coin::into_balance<T0>(0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::burn_btokens<T4, T0, T3>(arg4, arg6, &mut v2, 0x2::coin::value<T3>(&v2), arg0, arg9))
        };
        let (v3, v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, 0x2::balance::value<T1>(&arg8), 79226673515401279992447579054, arg0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), arg8, v5);
        0x2::balance::destroy_zero<T1>(v4);
        v3
    }

    public fun cetus<T0, T1>(arg0: &mut Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, *v2);
                let v4 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun choose(arg0: Race, arg1: u64) : (u64, u64) {
        let v0 = if (arg0.n >= 2) {
            if (arg1 > 0) {
                arg0.gain >= arg1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
        let v1 = Chosen{
            count  : arg0.n,
            winner : arg0.winner,
            input  : arg0.input,
            gain   : arg0.gain,
        };
        0x2::event::emit<Chosen>(v1);
        (arg0.winner, arg0.input)
    }

    public fun fork(arg0: &Grid) : Grid {
        Grid{
            inputs  : arg0.inputs,
            outputs : arg0.outputs,
            hops    : arg0.hops,
        }
    }

    public fun merge<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(&arg0) == 0 || 0x2::balance::value<T0>(&arg1) == 0, 7);
        0x2::balance::join<T0>(&mut arg0, arg1);
        arg0
    }

    public fun mma<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = mmax<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T0>(mmay<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun mmax<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, 0x2::balance::Balance<T1>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(), 0x2::balance::zero<T1>())
        };
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg2, true, true, arg5, 4295048016, arg0, arg1, arg6);
        0x2::balance::destroy_zero<T0>(v0);
        (0x1::option::some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(v2), v1)
    }

    public fun mmay<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, arg4: 0x2::balance::Balance<T0>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (0x1::option::is_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(&arg3)) {
            0x1::option::destroy_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg3);
            0x2::balance::destroy_zero<T0>(arg4);
            return 0x2::balance::zero<T0>()
        };
        let v0 = 0x1::option::destroy_some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg3);
        let (v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v0);
        assert!(v2 == 0, 8);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg2, v0, 0x2::balance::split<T0>(&mut arg4, v1), 0x2::balance::zero<T1>(), arg1, arg5);
        arg4
    }

    public fun mmb<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2) = mmbx<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T1>(mmby<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun mmbx<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, 0x2::balance::Balance<T0>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(), 0x2::balance::zero<T0>())
        };
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg2, false, true, arg5, 79226673515401279992447579055, arg0, arg1, arg6);
        0x2::balance::destroy_zero<T1>(v1);
        (0x1::option::some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(v2), v0)
    }

    public fun mmby<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, arg4: 0x2::balance::Balance<T1>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x1::option::is_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(&arg3)) {
            0x1::option::destroy_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg3);
            0x2::balance::destroy_zero<T1>(arg4);
            return 0x2::balance::zero<T1>()
        };
        let v0 = 0x1::option::destroy_some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg3);
        let (v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v0);
        assert!(v1 == 0, 8);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg2, v0, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg4, v2), arg1, arg5);
        arg4
    }

    public fun momentum<T0, T1>(arg0: &mut Grid, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                let v4 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v3) > 0) {
                    0
                } else {
                    0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun offer(arg0: &mut Race, arg1: Grid) {
        let (v0, v1) = best_of(&arg1);
        if (v1 > arg0.gain || v1 == arg0.gain && v0 < arg0.input) {
            arg0.winner = arg0.n;
            arg0.input = v0;
            arg0.gain = v1;
        };
        arg0.n = arg0.n + 1;
    }

    public fun pick(arg0: Grid, arg1: u64) : u64 {
        let v0 = if (arg0.hops >= 2) {
            if (arg0.hops <= 4) {
                arg1 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.inputs)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.inputs, v1);
            let v5 = *0x1::vector::borrow<u64>(&arg0.outputs, v1);
            if (v5 > v4 && v5 - v4 > v3) {
                v2 = v4;
                v3 = v5 - v4;
            };
            v1 = v1 + 1;
        };
        assert!(v3 >= arg1, 4);
        let v6 = Selected{
            input     : v2,
            alternate : false,
            gain      : v3,
        };
        0x2::event::emit<Selected>(v6);
        v2
    }

    public fun pick_two(arg0: Grid, arg1: Grid, arg2: u64) : (u64, bool) {
        assert!(arg0.hops == arg1.hops && arg0.inputs == arg1.inputs, 5);
        let (v0, v1) = best_of(&arg0);
        let (v2, v3) = best_of(&arg1);
        let v4 = v3 > v1 || v3 == v1 && v2 < v0;
        let (v5, v6) = if (v4) {
            (v2, v3)
        } else {
            (v0, v1)
        };
        assert!(arg2 > 0 && v6 >= arg2, 4);
        let v7 = Selected{
            input     : v5,
            alternate : v4,
            gain      : v6,
        };
        0x2::event::emit<Selected>(v7);
        (v5, v4)
    }

    public fun race() : Race {
        Race{
            n      : 0,
            winner : 0,
            input  : 0,
            gain   : 0,
        }
    }

    public fun sda<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = sdax<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T0>(sday<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun sdax<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) : (0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, 0x2::balance::Balance<T1>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(), 0x2::balance::zero<T1>())
        };
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg2, true, true, arg5, 4295048016, arg0, arg1, arg6);
        0x2::balance::destroy_zero<T0>(v0);
        (0x1::option::some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(v2), v1)
    }

    public fun sday<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, arg4: 0x2::balance::Balance<T0>, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (0x1::option::is_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(&arg3)) {
            0x1::option::destroy_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg3);
            0x2::balance::destroy_zero<T0>(arg4);
            return 0x2::balance::zero<T0>()
        };
        let v0 = 0x1::option::destroy_some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg3);
        let (v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v0);
        assert!(v2 == 0, 8);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg2, v0, 0x2::balance::split<T0>(&mut arg4, v1), 0x2::balance::zero<T1>(), arg1, arg5);
        arg4
    }

    public fun sdb<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2) = sdbx<T0, T1>(arg0, arg1, arg2, 0, 0, v0, arg4);
        0x2::balance::destroy_zero<T1>(sdby<T0, T1>(arg0, arg1, arg2, v1, arg3, arg4));
        v2
    }

    public fun sdbx<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) : (0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, 0x2::balance::Balance<T0>) {
        if (arg3 != arg4) {
            return (0x1::option::none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(), 0x2::balance::zero<T0>())
        };
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg2, false, true, arg5, 79226673515401279992447579055, arg0, arg1, arg6);
        0x2::balance::destroy_zero<T1>(v1);
        (0x1::option::some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(v2), v0)
    }

    public fun sdby<T0, T1>(arg0: &0x2::clock::Clock, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, arg4: 0x2::balance::Balance<T1>, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x1::option::is_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(&arg3)) {
            0x1::option::destroy_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg3);
            0x2::balance::destroy_zero<T1>(arg4);
            return 0x2::balance::zero<T1>()
        };
        let v0 = 0x1::option::destroy_some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg3);
        let (v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v0);
        assert!(v1 == 0, 8);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg2, v0, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg4, v2), arg1, arg5);
        arg4
    }

    public fun start(arg0: vector<u64>) : Grid {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0 && v0 <= 6, 1);
        let v1 = 0;
        let v2 = &arg0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(v2)) {
            let v4 = 0x1::vector::borrow<u64>(v2, v3);
            assert!(*v4 > v1, 2);
            v1 = *v4;
            v3 = v3 + 1;
        };
        Grid{
            inputs  : arg0,
            outputs : arg0,
            hops    : 0,
        }
    }

    public fun steamm<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut Grid, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T2, T3, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T0, T2>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T4, T1, T3>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T4>, arg5: &0x2::clock::Clock, arg6: bool) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = if (arg6) {
                    0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T4, T0, T2>(arg2, arg4, *v2, arg5)
                } else {
                    0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T4, T1, T3>(arg3, arg4, *v2, arg5)
                };
                if (v3 == 0) {
                    *v2 = 0;
                } else {
                    let v4 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::quote_swap<T2, T3, T5>(arg1, v3, arg6);
                    let v5 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::quote::amount_out_net(&v4);
                    let v6 = if (v5 == 0) {
                        0
                    } else if (arg6) {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T4, T1, T3>(arg3, arg4, v5, arg5)
                    } else {
                        0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T4, T0, T2>(arg2, arg4, v5, arg5)
                    };
                    *v2 = v6;
                };
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun suidexv3<T0, T1>(arg0: &mut Grid, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                let v4 = if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v3) > 0) {
                    0
                } else {
                    0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    // decompiled from Move bytecode v7
}

