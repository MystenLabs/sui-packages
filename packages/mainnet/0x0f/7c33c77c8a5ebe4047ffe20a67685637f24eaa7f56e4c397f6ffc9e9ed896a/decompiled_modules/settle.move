module 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle {
    struct ArbReceiptV3<phantom T0> {
        repay_amount: u64,
        min_profit: u64,
    }

    public fun begin_arb<T0>(arg0: u64, arg1: u64) : ArbReceiptV3<T0> {
        assert!(arg0 > 0, 2003);
        assert!(arg1 > 0, 2002);
        assert!((arg0 as u128) + (arg1 as u128) <= 18446744073709551615, 2004);
        ArbReceiptV3<T0>{
            repay_amount : arg0,
            min_profit   : arg1,
        }
    }

    public fun cold_treasury() : address {
        @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7
    }

    public fun exact_pay_refund_cold<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0, 2003);
        assert!(arg2 > 0, 2002);
        let v0 = (arg1 as u128) + (arg2 as u128);
        assert!(v0 <= 18446744073709551615, 2004);
        assert!((0x2::balance::value<T0>(&arg0) as u128) >= v0, 2001);
        0x2::balance::send_funds<T0>(arg0, @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7);
        0x2::balance::split<T0>(&mut arg0, arg1)
    }

    public fun min_profit<T0>(arg0: &ArbReceiptV3<T0>) : u64 {
        arg0.min_profit
    }

    public fun repay_amount<T0>(arg0: &ArbReceiptV3<T0>) : u64 {
        arg0.repay_amount
    }

    public fun send_nonzero_or_destroy_zero<T0>(arg0: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(arg0, @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun settle_arb_coin_cold<T0>(arg0: ArbReceiptV3<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x2::coin::from_balance<T0>(settle_arb_cold<T0>(arg0, 0x2::coin::into_balance<T0>(arg1)), arg2)
    }

    public fun settle_arb_cold<T0>(arg0: ArbReceiptV3<T0>, arg1: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        let ArbReceiptV3 {
            repay_amount : v0,
            min_profit   : v1,
        } = arg0;
        exact_pay_refund_cold<T0>(arg1, v0, v1)
    }

    public fun settle_surplus_cold<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64) {
        assert!(arg1 > 0, 2002);
        assert!(0x2::balance::value<T0>(&arg0) >= arg1, 2001);
        0x2::balance::send_funds<T0>(arg0, @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7);
    }

    public fun settle_with_rem_and_split_repay_cold<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg0, arg1);
        exact_pay_refund_cold<T0>(arg0, arg2, arg3)
    }

    // decompiled from Move bytecode v7
}

