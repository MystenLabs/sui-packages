module 0x2a530b9c6aa7ac619c21bbe8ffefc3c0850b3fc98325daf7583feec22ffedaa7::profit_guard {
    struct ArbReceipt<phantom T0> {
        repay_amount: u64,
        min_profit: u64,
        treasury: address,
    }

    struct ArbSettledEvent has copy, drop {
        repay_amount: u64,
        net_profit: u64,
        treasury: address,
    }

    public fun assert_profit_and_keep<T0>(arg0: ArbReceipt<T0>, arg1: 0x2::balance::Balance<T0>) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let ArbReceipt {
            repay_amount : v0,
            min_profit   : v1,
            treasury     : v2,
        } = arg0;
        assert!((0x2::balance::value<T0>(&arg1) as u128) >= (v0 as u128) + (v1 as u128), 1001);
        let v3 = ArbSettledEvent{
            repay_amount : v0,
            net_profit   : 0x2::balance::value<T0>(&arg1),
            treasury     : v2,
        };
        0x2::event::emit<ArbSettledEvent>(v3);
        (0x2::balance::split<T0>(&mut arg1, v0), arg1)
    }

    public fun assert_profit_and_settle<T0>(arg0: ArbReceipt<T0>, arg1: 0x2::balance::Balance<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let ArbReceipt {
            repay_amount : v0,
            min_profit   : v1,
            treasury     : v2,
        } = arg0;
        assert!((0x2::balance::value<T0>(&arg1) as u128) >= (v0 as u128) + (v1 as u128), 1001);
        let v3 = 0x2::balance::value<T0>(&arg1);
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg1, arg2), v2);
        } else {
            0x2::balance::destroy_zero<T0>(arg1);
        };
        let v4 = ArbSettledEvent{
            repay_amount : v0,
            net_profit   : v3,
            treasury     : v2,
        };
        0x2::event::emit<ArbSettledEvent>(v4);
        0x2::balance::split<T0>(&mut arg1, v0)
    }

    public fun assert_profit_coin_and_settle<T0>(arg0: ArbReceipt<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = assert_profit_and_settle<T0>(arg0, 0x2::coin::into_balance<T0>(arg1), arg2);
        0x2::coin::from_balance<T0>(v0, arg2)
    }

    public fun begin_arb<T0>(arg0: u64, arg1: u64, arg2: address) : ArbReceipt<T0> {
        assert!(arg0 > 0, 1003);
        assert!(arg2 != @0x0, 1002);
        assert!((arg0 as u128) + (arg1 as u128) <= 18446744073709551615, 1004);
        ArbReceipt<T0>{
            repay_amount : arg0,
            min_profit   : arg1,
            treasury     : arg2,
        }
    }

    public fun min_profit<T0>(arg0: &ArbReceipt<T0>) : u64 {
        arg0.min_profit
    }

    public fun repay_amount<T0>(arg0: &ArbReceipt<T0>) : u64 {
        arg0.repay_amount
    }

    public fun treasury<T0>(arg0: &ArbReceipt<T0>) : address {
        arg0.treasury
    }

    // decompiled from Move bytecode v7
}

