module 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::kriya_amm {
    public fun swap_a_to_b<T0, T1>(arg0: &mut 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::coin::into_balance<T1>(0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::swap_token_x<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg3), 0x2::balance::value<T0>(&arg1), arg2, arg3));
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T1>(&v0, arg2);
        v0
    }

    public fun swap_b_to_a<T0, T1>(arg0: &mut 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::coin::into_balance<T0>(0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::swap_token_y<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg1, arg3), 0x2::balance::value<T1>(&arg1), arg2, arg3));
        0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement::check_output<T0>(&v0, arg2);
        v0
    }

    // decompiled from Move bytecode v7
}

