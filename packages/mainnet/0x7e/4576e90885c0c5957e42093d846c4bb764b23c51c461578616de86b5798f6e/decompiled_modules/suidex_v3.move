module 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::suidex_v3 {
    public fun borrow_a_to_b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T0>) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, true, true, arg3, arg4, arg2, arg1, arg8);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        let v4 = v1;
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T1>(&v4, arg5);
        let (v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v3);
        assert!(v6 == 0, 200);
        (v4, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::new_ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T0>(v3, v5, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg0), arg6, arg7, arg8))
    }

    public fun borrow_b_to_a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T1>) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, false, true, arg3, arg4, arg2, arg1, arg8);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        let v4 = v0;
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T0>(&v4, arg5);
        let (v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v3);
        assert!(v5 == 0, 200);
        (v4, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::new_ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T1>(v3, v6, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg0), arg6, arg7, arg8))
    }

    public fun repay_a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: 0x2::balance::Balance<T0>, arg3: 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T0>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Guard<T0>) {
        let (v0, v1, v2) = 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::unpack<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T0>(arg3, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg0));
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v0, 0x2::balance::split<T0>(&mut arg2, v1), 0x2::balance::zero<T1>(), arg1, arg4);
        (arg2, v2)
    }

    public fun repay_b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: 0x2::balance::Balance<T1>, arg3: 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Ticket<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T1>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::Guard<T1>) {
        let (v0, v1, v2) = 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::unpack<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, T1>(arg3, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg0));
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v0, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v1), arg1, arg4);
        (arg2, v2)
    }

    public fun swap_a_to_b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, true, true, 0x2::balance::value<T0>(&arg3), arg4, arg2, arg1, arg6);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        let v4 = v1;
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T1>(&v4, arg5);
        let (v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v3);
        assert!(v6 == 0, 200);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v3, 0x2::balance::split<T0>(&mut arg3, v5), 0x2::balance::zero<T1>(), arg1, arg6);
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::refund<T0>(arg3, arg6);
        v4
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, false, true, 0x2::balance::value<T1>(&arg3), arg4, arg2, arg1, arg6);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        let v4 = v0;
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T0>(&v4, arg5);
        let (v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v3);
        assert!(v5 == 0, 200);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v3, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, v6), arg1, arg6);
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::refund<T1>(arg3, arg6);
        v4
    }

    // decompiled from Move bytecode v7
}

