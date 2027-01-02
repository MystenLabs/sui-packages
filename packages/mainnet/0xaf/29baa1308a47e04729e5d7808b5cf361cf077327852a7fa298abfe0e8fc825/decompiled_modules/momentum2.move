module 0x28538f71b925686eac4f52050f9d456226298000281f658ad0c0876b02d98295::momentum2 {
    public fun flash_a2b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, true, true, arg1, lim_a2b(arg2), arg3, arg4, arg5);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    public fun flash_b2a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg0, false, true, arg1, lim_b2a(arg2), arg3, arg4, arg5);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    fun lim_a2b(arg0: u128) : u128 {
        if (arg0 == 0) {
            4295048017
        } else {
            arg0
        }
    }

    fun lim_b2a(arg0: u128) : u128 {
        if (arg0 == 0) {
            79226673515401279992447579054
        } else {
            arg0
        }
    }

    public fun repay_settle_a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg3: u64, arg4: address, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) {
        let (v0, _) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg2);
        assert!(0x2::balance::value<T0>(&arg1) >= v0, 1);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::split<T0>(&mut arg1, v0), 0x2::balance::zero<T1>(), arg5, arg6);
        0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::settle::settle_ab<T0>(arg1, arg3, arg4);
    }

    public fun repay_settle_b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg3: u64, arg4: address, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) {
        let (_, v1) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg2);
        assert!(0x2::balance::value<T1>(&arg1) >= v1, 1);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg1, v1), arg5, arg6);
        0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::settle::settle_ab<T1>(arg1, arg3, arg4);
    }

    public fun repay_settle_sui_gas_a<T0>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<0x2::sui::SUI, T0>, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg3: u64, arg4: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) {
        let (v0, _) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg2);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1) >= v0, 1);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<0x2::sui::SUI, T0>(arg0, arg2, 0x2::balance::split<0x2::sui::SUI>(&mut arg1, v0), 0x2::balance::zero<T0>(), arg5, arg6);
        0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::settle::settle_sui_to_gas(arg1, arg3, arg4);
    }

    public fun repay_settle_sui_gas_b<T0>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, 0x2::sui::SUI>, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg3: u64, arg4: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) {
        let (_, v1) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg2);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1) >= v1, 1);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, 0x2::sui::SUI>(arg0, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<0x2::sui::SUI>(&mut arg1, v1), arg5, arg6);
        0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::settle::settle_sui_to_gas(arg1, arg3, arg4);
    }

    public fun swap_a2b<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::balance::value<T0>(&arg1);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2) = flash_a2b<T0, T1>(arg0, v0, arg2, arg3, arg4, arg5);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v2, arg1, 0x2::balance::zero<T1>(), arg4, arg5);
        v1
    }

    public fun swap_b2a<T0, T1>(arg0: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg1);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg1);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2) = flash_b2a<T0, T1>(arg0, v0, arg2, arg3, arg4, arg5);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg0, v2, 0x2::balance::zero<T0>(), arg1, arg4, arg5);
        v1
    }

    // decompiled from Move bytecode v7
}

