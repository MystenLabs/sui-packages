module 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_momentum {
    public fun flash_borrow_a<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, false, false, arg1, arg2, arg3, arg4, arg5);
        let v3 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T0>(&v3, arg1);
        (v3, v2)
    }

    public fun flash_borrow_b<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, true, false, arg1, arg2, arg3, arg4, arg5);
        let v3 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T1>(&v3, arg1);
        (v3, v2)
    }

    public fun flash_pay_amounts(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) : (u64, u64) {
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(arg0)
    }

    public fun flash_repay_owe_a<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg2);
        assert!(v1 == 0, 103);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, arg2, 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T0>(&mut arg1, v0), 0x2::balance::zero<T1>(), arg3, arg4);
        arg1
    }

    public fun flash_repay_owe_b<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg2);
        assert!(v0 == 0, 103);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::zero<T0>(), 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T1>(&mut arg1, v1), arg3, arg4);
        arg1
    }

    public fun swap_a_to_b<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u128, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        if (v0 == 0) {
            let v1 = 0x2::balance::zero<T1>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v1, arg3);
            return (arg1, v1)
        };
        let (v2, v3, v4) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, true, true, v0, arg2, arg4, arg5, arg6);
        let v5 = v3;
        0x2::balance::join<T0>(&mut arg1, v2);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v5, arg3);
        (flash_repay_owe_a<T0, T1>(arg0, arg1, v4, arg5, arg6), v5)
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u128, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T1>(&arg1);
        if (v0 == 0) {
            let v1 = 0x2::balance::zero<T0>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v1, arg3);
            return (arg1, v1)
        };
        let (v2, v3, v4) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, false, true, v0, arg2, arg4, arg5, arg6);
        let v5 = v2;
        0x2::balance::join<T1>(&mut arg1, v3);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v5, arg3);
        (flash_repay_owe_b<T0, T1>(arg0, arg1, v4, arg5, arg6), v5)
    }

    // decompiled from Move bytecode v7
}

