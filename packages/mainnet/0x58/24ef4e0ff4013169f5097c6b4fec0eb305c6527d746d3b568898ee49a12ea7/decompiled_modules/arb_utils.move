module 0x5824ef4e0ff4013169f5097c6b4fec0eb305c6527d746d3b568898ee49a12ea7::arb_utils {
    public fun settle<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(&arg0) >= arg1, 2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, @0x36e47aab376f5729d54f00aa442ed09a4da73b44aa44aee1cbf11135ce603413);
    }

    public fun split_frac<T0>(arg0: &mut 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg2 != 0 && arg1 <= arg2, 1);
        0x2::coin::split<T0>(arg0, (((0x2::coin::value<T0>(arg0) as u128) * (arg1 as u128) / (arg2 as u128)) as u64), arg3)
    }

    // decompiled from Move bytecode v7
}

