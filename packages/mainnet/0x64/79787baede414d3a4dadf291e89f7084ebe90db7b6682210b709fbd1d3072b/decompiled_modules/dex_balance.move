module 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance {
    public(friend) fun check_borrowed<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) == arg1, 101);
    }

    public(friend) fun check_output<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 102);
    }

    public(friend) fun take_payment<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 100);
        0x2::balance::split<T0>(arg0, arg1)
    }

    // decompiled from Move bytecode v7
}

