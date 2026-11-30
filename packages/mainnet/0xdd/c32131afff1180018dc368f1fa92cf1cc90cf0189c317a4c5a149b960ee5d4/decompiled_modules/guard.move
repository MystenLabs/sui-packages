module 0xddc32131afff1180018dc368f1fa92cf1cc90cf0189c317a4c5a149b960ee5d4::guard {
    public fun settle<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T0>) {
        assert!(0x2::coin::value<T0>(&arg0) >= arg1 + arg2 + arg3, 0);
        (0x2::coin::split<T0>(&mut arg0, arg1, arg4), arg0)
    }

    // decompiled from Move bytecode v7
}

