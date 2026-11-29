module 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::scallop {
    public fun borrow<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg1: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::FlashLoan<T0>, T0>) {
        assert!(arg2 > 0, 201);
        let (v0, v1) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::flash_loan::borrow_flash_loan<T0>(arg0, arg1, arg2, arg5);
        let v2 = v1;
        (0x2::coin::into_balance<T0>(v0), 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::new_ticket<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::FlashLoan<T0>, T0>(v2, 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::flash_loan_loan_amount<T0>(&v2) + 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::flash_loan_fee<T0>(&v2), 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg1), arg3, arg4, arg5))
    }

    public fun repay<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg1: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg2: 0x2::balance::Balance<T0>, arg3: 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::FlashLoan<T0>, T0>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Guard<T0>) {
        let (v0, v1, v2) = 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::unpack<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::FlashLoan<T0>, T0>(arg3, 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg1));
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::flash_loan::repay_flash_loan<T0>(arg0, arg1, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg2, v1), arg4), v0, arg4);
        (arg2, v2)
    }

    // decompiled from Move bytecode v7
}

