module 0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_deepbook {
    struct FlashBorrowReceipt<phantom T0, phantom T1> {
        loan: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan,
        amount: u64,
        borrow_a: bool,
    }

    public fun flash_borrow_a<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, FlashBorrowReceipt<T0, T1>) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg1, arg2);
        let v2 = 0x2::coin::into_balance<T0>(v0);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T0>(&v2, arg1);
        let v3 = FlashBorrowReceipt<T0, T1>{
            loan     : v1,
            amount   : arg1,
            borrow_a : true,
        };
        (v2, v3)
    }

    public fun flash_borrow_b<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, FlashBorrowReceipt<T0, T1>) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg1, arg2);
        let v2 = 0x2::coin::into_balance<T1>(v0);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_borrowed<T1>(&v2, arg1);
        let v3 = FlashBorrowReceipt<T0, T1>{
            loan     : v1,
            amount   : arg1,
            borrow_a : false,
        };
        (v2, v3)
    }

    public fun flash_pay_amount<T0, T1>(arg0: &FlashBorrowReceipt<T0, T1>) : u64 {
        arg0.amount
    }

    public fun flash_repay_owe_a<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: FlashBorrowReceipt<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let FlashBorrowReceipt {
            loan     : v0,
            amount   : v1,
            borrow_a : v2,
        } = arg2;
        assert!(v2, 103);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg0, 0x2::coin::from_balance<T0>(0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T0>(&mut arg1, v1), arg3), v0);
        arg1
    }

    public fun flash_repay_owe_b<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: FlashBorrowReceipt<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let FlashBorrowReceipt {
            loan     : v0,
            amount   : v1,
            borrow_a : v2,
        } = arg2;
        assert!(!v2, 103);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg0, 0x2::coin::from_balance<T1>(0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::take_payment<T1>(&mut arg1, v1), arg3), v0);
        arg1
    }

    public fun swap_a_to_b<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            let v0 = 0x2::balance::zero<T1>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v0, arg2);
            return (arg1, v0, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>())
        };
        let (v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg3, arg4);
        let v4 = 0x2::coin::into_balance<T1>(v2);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T1>(&v4, arg2);
        (0x2::coin::into_balance<T0>(v1), v4, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v3))
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        if (0x2::balance::value<T1>(&arg1) == 0) {
            let v0 = 0x2::balance::zero<T0>();
            0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v0, arg2);
            return (arg1, v0, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>())
        };
        let (v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg1, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg3, arg4);
        let v4 = 0x2::coin::into_balance<T0>(v1);
        0x6479787baede414d3a4dadf291e89f7084ebe90db7b6682210b709fbd1d3072b::dex_balance::check_output<T0>(&v4, arg2);
        (0x2::coin::into_balance<T1>(v2), v4, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v3))
    }

    // decompiled from Move bytecode v7
}

