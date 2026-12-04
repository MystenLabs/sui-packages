module 0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::ferra_dlmm {
    public fun swap_a_to_b<T0, T1>(arg0: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::GlobalConfig, arg1: &mut 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::LBPair<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::swap<T0, T1>(arg0, arg1, true, arg4, 0x2::coin::from_balance<T0>(arg3, arg5), 0x2::coin::zero<T1>(arg5), arg2, arg5);
        0x2::coin::destroy_zero<T0>(v0);
        let v2 = 0x2::coin::into_balance<T1>(v1);
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T1>(&v2, arg4);
        v2
    }

    public fun swap_b_to_a<T0, T1>(arg0: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::GlobalConfig, arg1: &mut 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::LBPair<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::swap<T0, T1>(arg0, arg1, false, arg4, 0x2::coin::zero<T0>(arg5), 0x2::coin::from_balance<T1>(arg3, arg5), arg2, arg5);
        0x2::coin::destroy_zero<T1>(v1);
        let v2 = 0x2::coin::into_balance<T0>(v0);
        0x7e4576e90885c0c5957e42093d846c4bb764b23c51c461578616de86b5798f6e::settlement::check_output<T0>(&v2, arg4);
        v2
    }

    // decompiled from Move bytecode v7
}

