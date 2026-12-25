module 0x9564057822c51830fb42c0d5f9bfd9146e640f999280716292b9108d44336413::arb_guard {
    public fun split_repay_and_assert_profit<T0>(arg0: &mut 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!((0x2::coin::value<T0>(arg0) as u128) >= (arg1 as u128) + (arg2 as u128), 1001);
        0x2::coin::split<T0>(arg0, arg1, arg3)
    }

    // decompiled from Move bytecode v7
}

