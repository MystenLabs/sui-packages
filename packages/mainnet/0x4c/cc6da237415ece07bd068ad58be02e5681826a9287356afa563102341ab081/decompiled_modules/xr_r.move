module 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::xr_r {
    public fun rs0<T0, T1>(arg0: &mut 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::Ht, arg1: &mut 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::bl(arg0, 0x2::object::id<0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>>(arg1), true);
        if (!0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T0>(arg2);
            return 0x2::balance::zero<T1>()
        };
        0x2::coin::into_balance<T1>(0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::swap_token_x<T0, T1>(arg1, 0x2::coin::from_balance<T0>(arg2, arg3), 0x2::balance::value<T0>(&arg2), 0, arg3))
    }

    public fun rs1<T0, T1>(arg0: &mut 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::Ht, arg1: &mut 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::bl(arg0, 0x2::object::id<0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>>(arg1), false);
        if (!0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T1>(arg2);
            return 0x2::balance::zero<T0>()
        };
        0x2::coin::into_balance<T0>(0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::swap_token_y<T0, T1>(arg1, 0x2::coin::from_balance<T1>(arg2, arg3), 0x2::balance::value<T1>(&arg2), 0, arg3))
    }

    // decompiled from Move bytecode v7
}

