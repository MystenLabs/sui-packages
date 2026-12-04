module 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::deepbook {
    public fun borrow_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T0>) {
        assert!(arg1 > 0, 201);
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg1, arg4);
        (0x2::coin::into_balance<T0>(v0), 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::new_ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T0>(v1, arg1, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0), arg2, arg3, arg4))
    }

    public fun borrow_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T1>) {
        assert!(arg1 > 0, 201);
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg1, arg4);
        (0x2::coin::into_balance<T1>(v0), 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::new_ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T1>(v1, arg1, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0), arg2, arg3, arg4))
    }

    public fun refund_deep_change(arg0: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg1: &mut 0x2::tx_context::TxContext) {
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::refund<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg0, arg1);
    }

    public fun repay_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T0>, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Guard<T0>) {
        let (v0, v1, v2) = 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::unpack<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T0>(arg2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0));
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg0, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1, v1), arg3), v0);
        (arg1, v2)
    }

    public fun repay_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Ticket<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T1>, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::Guard<T1>) {
        let (v0, v1, v2) = 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::unpack<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, T1>(arg2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0));
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg0, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg1, v1), arg3), v0);
        (arg1, v2)
    }

    public fun swap_a_to_b<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg2, arg5), 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3, arg5), arg4, arg1, arg5);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::refund<T0>(0x2::coin::into_balance<T0>(v0), arg5);
        let v3 = 0x2::coin::into_balance<T1>(v1);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T1>(&v3, arg4);
        (v3, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2))
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T1>, arg3: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg2, arg5), 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3, arg5), arg4, arg1, arg5);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::refund<T1>(0x2::coin::into_balance<T1>(v1), arg5);
        let v3 = 0x2::coin::into_balance<T0>(v0);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T0>(&v3, arg4);
        (v3, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2))
    }

    // decompiled from Move bytecode v7
}

