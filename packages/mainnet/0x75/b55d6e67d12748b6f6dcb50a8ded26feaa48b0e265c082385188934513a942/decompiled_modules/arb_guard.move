module 0x75b55d6e67d12748b6f6dcb50a8ded26feaa48b0e265c082385188934513a942::arb_guard {
    struct ArbReceipt<phantom T0> {
        amount_in: u64,
        min_profit: u64,
    }

    struct ArbProfit<phantom T0> has copy, drop {
        amount_in: u64,
        amount_out: u64,
        profit: u64,
    }

    public fun begin<T0>(arg0: u64, arg1: u64) : ArbReceipt<T0> {
        assert!((arg0 as u128) + (arg1 as u128) <= 18446744073709551615, 2);
        ArbReceipt<T0>{
            amount_in  : arg0,
            min_profit : arg1,
        }
    }

    public fun check_and_join<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &mut 0x2::coin::Coin<T0>, arg2: u64, arg3: u64) {
        settle<T0>(arg0, arg1, begin<T0>(arg2, arg3));
    }

    public fun repay_and_keep<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T0>) {
        assert!((arg1 as u128) + (arg2 as u128) <= 18446744073709551615, 2);
        let v0 = 0x2::coin::value<T0>(&arg0);
        assert!(v0 >= arg1 + arg2, 1);
        let v1 = ArbProfit<T0>{
            amount_in  : arg1,
            amount_out : v0,
            profit     : v0 - arg1,
        };
        0x2::event::emit<ArbProfit<T0>>(v1);
        (0x2::coin::split<T0>(&mut arg0, arg1, arg3), arg0)
    }

    public fun settle<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &mut 0x2::coin::Coin<T0>, arg2: ArbReceipt<T0>) {
        let ArbReceipt {
            amount_in  : v0,
            min_profit : v1,
        } = arg2;
        let v2 = 0x2::coin::value<T0>(&arg0);
        assert!(v2 >= v0 + v1, 1);
        let v3 = ArbProfit<T0>{
            amount_in  : v0,
            amount_out : v2,
            profit     : v2 - v0,
        };
        0x2::event::emit<ArbProfit<T0>>(v3);
        0x2::coin::join<T0>(arg1, arg0);
    }

    // decompiled from Move bytecode v7
}

