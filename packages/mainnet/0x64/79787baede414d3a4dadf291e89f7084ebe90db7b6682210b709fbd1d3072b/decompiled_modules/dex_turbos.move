module 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_turbos {
    public fun flash_borrow_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, @0x0, false, (arg1 as u128), false, arg2, arg3, arg4, arg5);
        0x2::coin::destroy_zero<T1>(v1);
        let v3 = 0x2::coin::into_balance<T0>(v0);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T0>(&v3, arg1);
        (v3, v2)
    }

    public fun flash_borrow_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, @0x0, true, (arg1 as u128), false, arg2, arg3, arg4, arg5);
        0x2::coin::destroy_zero<T0>(v0);
        let v3 = 0x2::coin::into_balance<T1>(v1);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T1>(&v3, arg1);
        (v3, v2)
    }

    public fun flash_pay_amount<T0, T1>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) : u64 {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(arg0);
        v2
    }

    public fun flash_repay_owe_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T0>, arg2: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (_, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg2);
        assert!(v1, 103);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T0>(&mut arg1, v2), arg4), 0x2::coin::zero<T1>(arg4), arg2, arg3);
        arg1
    }

    public fun flash_repay_owe_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T1>, arg2: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (_, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg2);
        assert!(!v1, 103);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg4), 0x2::coin::from_balance<T1>(0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T1>(&mut arg1, v2), arg4), arg2, arg3);
        arg1
    }

    public fun swap_a_to_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T0>, arg2: u128, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        if (v0 == 0) {
            let v1 = 0x2::balance::zero<T1>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v1, arg3);
            return (arg1, v1)
        };
        let (v2, v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, @0x0, true, (v0 as u128), true, arg2, arg4, arg5, arg6);
        0x2::balance::join<T0>(&mut arg1, 0x2::coin::into_balance<T0>(v2));
        let v5 = 0x2::coin::into_balance<T1>(v3);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v5, arg3);
        (flash_repay_owe_a<T0, T1, T2>(arg0, arg1, v4, arg5, arg6), v5)
    }

    public fun swap_b_to_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::balance::Balance<T1>, arg2: u128, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T1>(&arg1);
        if (v0 == 0) {
            let v1 = 0x2::balance::zero<T0>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v1, arg3);
            return (arg1, v1)
        };
        let (v2, v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, @0x0, false, (v0 as u128), true, arg2, arg4, arg5, arg6);
        0x2::balance::join<T1>(&mut arg1, 0x2::coin::into_balance<T1>(v3));
        let v5 = 0x2::coin::into_balance<T0>(v2);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v5, arg3);
        (flash_repay_owe_b<T0, T1, T2>(arg0, arg1, v4, arg5, arg6), v5)
    }

    // decompiled from Move bytecode v7
}

