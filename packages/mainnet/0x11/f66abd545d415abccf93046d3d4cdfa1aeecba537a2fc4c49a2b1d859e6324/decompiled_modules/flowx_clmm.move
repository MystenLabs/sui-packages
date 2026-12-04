module 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::flowx_clmm {
    public fun swap_a_to_b<T0, T1>(arg0: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg1: u64, arg2: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg3: &0x2::clock::Clock, arg4: u128, arg5: 0x2::balance::Balance<T0>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::swap_router::swap_exact_x_to_y<T0, T1>(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg0, arg1), 0x2::coin::from_balance<T0>(arg5, arg7), arg4, arg2, arg3, arg7);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T1>(&v0, arg6);
        v0
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg1: u64, arg2: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg3: &0x2::clock::Clock, arg4: u128, arg5: 0x2::balance::Balance<T1>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::swap_router::swap_exact_y_to_x<T0, T1>(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg0, arg1), 0x2::coin::from_balance<T1>(arg5, arg7), arg4, arg2, arg3, arg7);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T0>(&v0, arg6);
        v0
    }

    public fun swap_exact_input<T0, T1>(arg0: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg1: u64, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: u128, arg5: u64, arg6: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_deadline(arg7, arg5);
        let v0 = 0x2::coin::into_balance<T1>(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::swap_router::swap_exact_input<T0, T1>(arg0, arg1, 0x2::coin::from_balance<T0>(arg2, arg8), arg3, arg4, arg5, arg6, arg7, arg8));
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T1>(&v0, arg3);
        v0
    }

    // decompiled from Move bytecode v7
}

