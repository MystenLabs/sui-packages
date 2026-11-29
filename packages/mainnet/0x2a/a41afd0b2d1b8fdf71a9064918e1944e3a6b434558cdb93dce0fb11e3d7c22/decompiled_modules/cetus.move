module 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::cetus {
    public fun borrow_a_to_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T0>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, arg3, arg4, arg2);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        let v4 = v1;
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T1>(&v4, arg5);
        (v4, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::new_ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T0>(v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1), arg6, arg7, arg8))
    }

    public fun borrow_b_to_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, arg3, arg4, arg2);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        let v4 = v0;
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T0>(&v4, arg5);
        (v4, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::new_ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T1>(v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3), 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1), arg6, arg7, arg8))
    }

    public fun repay_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T0>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Guard<T0>) {
        let (v0, v1, v2) = 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::unpack<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T0>(arg3, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v1), 0x2::balance::zero<T1>(), v0);
        (arg2, v2)
    }

    public fun repay_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Ticket<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T1>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::Guard<T1>) {
        let (v0, v1, v2) = 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::unpack<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, T1>(arg3, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v1), v0);
        (arg2, v2)
    }

    public fun swap_a_to_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, 0x2::balance::value<T0>(&arg3), arg4, arg2);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        let v4 = v1;
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T1>(&v4, arg5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::refund<T0>(arg3, arg6);
        v4
    }

    public fun swap_b_to_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&arg3), arg4, arg2);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        let v4 = v0;
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T0>(&v4, arg5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), v3);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::refund<T1>(arg3, arg6);
        v4
    }

    // decompiled from Move bytecode v7
}

