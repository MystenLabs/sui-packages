module 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::suiswap {
    public fun swap_a_to_b<T0, T1>(arg0: &mut 0x361dd589b98e8fcda9a7ee53b85efabef3569d00416640d2faa516e3801d7ffc::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v0, 0x2::coin::from_balance<T0>(arg2, arg4));
        let (v1, v2) = 0x361dd589b98e8fcda9a7ee53b85efabef3569d00416640d2faa516e3801d7ffc::pool::do_swap_x_to_y_direct<T0, T1>(arg0, v0, 0x2::balance::value<T0>(&arg2), arg1, arg4);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::refund<T0>(0x2::coin::into_balance<T0>(v1), arg4);
        let v3 = 0x2::coin::into_balance<T1>(v2);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T1>(&v3, arg3);
        v3
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0x361dd589b98e8fcda9a7ee53b85efabef3569d00416640d2faa516e3801d7ffc::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T1>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
        0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v0, 0x2::coin::from_balance<T1>(arg2, arg4));
        let (v1, v2) = 0x361dd589b98e8fcda9a7ee53b85efabef3569d00416640d2faa516e3801d7ffc::pool::do_swap_y_to_x_direct<T0, T1>(arg0, v0, 0x2::balance::value<T1>(&arg2), arg1, arg4);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::refund<T1>(0x2::coin::into_balance<T1>(v1), arg4);
        let v3 = 0x2::coin::into_balance<T0>(v2);
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T0>(&v3, arg3);
        v3
    }

    // decompiled from Move bytecode v7
}

