module 0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::turbos {
    public fun swap_a_to_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: u128, arg4: u64, arg5: 0x2::balance::Balance<T0>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_deadline(arg2, arg4);
        let v0 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v0, 0x2::coin::from_balance<T0>(arg5, arg7));
        let (v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::swap_router::swap_a_b_with_return_<T0, T1, T2>(arg0, v0, 0x2::balance::value<T0>(&arg5), arg6, arg3, true, 0x2::tx_context::sender(arg7), arg4, arg2, arg1, arg7);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::refund<T0>(0x2::coin::into_balance<T0>(v2), arg7);
        let v3 = 0x2::coin::into_balance<T1>(v1);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T1>(&v3, arg6);
        v3
    }

    public fun swap_b_to_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: u128, arg4: u64, arg5: 0x2::balance::Balance<T1>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_deadline(arg2, arg4);
        let v0 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
        0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v0, 0x2::coin::from_balance<T1>(arg5, arg7));
        let (v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::swap_router::swap_b_a_with_return_<T0, T1, T2>(arg0, v0, 0x2::balance::value<T1>(&arg5), arg6, arg3, true, 0x2::tx_context::sender(arg7), arg4, arg2, arg1, arg7);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::refund<T1>(0x2::coin::into_balance<T1>(v2), arg7);
        let v3 = 0x2::coin::into_balance<T0>(v1);
        0x2aa41afd0b2d1b8fdf71a9064918e1944e3a6b434558cdb93dce0fb11e3d7c22::settlement::check_output<T0>(&v3, arg6);
        v3
    }

    // decompiled from Move bytecode v7
}

