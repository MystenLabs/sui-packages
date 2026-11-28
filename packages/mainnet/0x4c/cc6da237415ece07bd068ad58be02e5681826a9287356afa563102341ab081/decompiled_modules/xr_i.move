module 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::xr_i {
    public fun is0<T0, T1>(arg0: &mut 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::Ht, arg1: &mut 0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Pool<T0, T1>, arg2: &0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Global, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::bl(arg0, 0x2::object::id<0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Pool<T0, T1>>(arg1), true);
        if (!0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<T1>()
        };
        0x2::coin::into_balance<T1>(0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::router::swap_exact_x_to_y_with_return<T0, T1>(arg2, arg1, 0x2::coin::from_balance<T0>(arg3, arg4), 0, arg4))
    }

    public fun is1<T0, T1>(arg0: &mut 0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::Ht, arg1: &mut 0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Pool<T0, T1>, arg2: &0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Global, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::bl(arg0, 0x2::object::id<0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::manage::Pool<T0, T1>>(arg1), false);
        if (!0x4ccc6da237415ece07bd068ad58be02e5681826a9287356afa563102341ab081::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T1>(arg3);
            return 0x2::balance::zero<T0>()
        };
        0x2::coin::into_balance<T0>(0xdae28ab9ab072c647c4e8f2057a8f17dcc4847e42d6a8258df4b376ae183c872::router::swap_exact_y_to_x_with_return<T0, T1>(arg2, arg1, 0x2::coin::from_balance<T1>(arg3, arg4), 0, arg4))
    }

    // decompiled from Move bytecode v7
}

