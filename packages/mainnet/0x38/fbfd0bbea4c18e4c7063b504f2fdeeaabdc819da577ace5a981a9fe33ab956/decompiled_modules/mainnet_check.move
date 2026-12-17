module 0x38fbfd0bbea4c18e4c7063b504f2fdeeaabdc819da577ace5a981a9fe33ab956::mainnet_check {
    struct MainnetCheck has drop {
        dummy_field: bool,
    }

    struct Destination has copy, drop, store {
        dummy_field: bool,
    }

    public fun act<T0>(arg0: &mut 0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::Session<MainnetCheck>, arg1: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg2: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::send_funds<T0>(0x2::coin::from_balance<T0>(0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::spend<T0, MainnetCheck>(arg0, arg1, arg2, 0x1::internal::permit<MainnetCheck>(), arg3, arg4), arg4), destination(arg0));
    }

    public fun destination(arg0: &0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::Session<MainnetCheck>) : address {
        let v0 = Destination{dummy_field: false};
        *0x2::dynamic_field::borrow<Destination, address>(0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::uid<MainnetCheck>(arg0), v0)
    }

    public fun open<T0>(arg0: &mut 0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::Registry, arg1: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg2: u64, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::open<T0, MainnetCheck>(arg0, arg1, arg2, 0x1::internal::permit<MainnetCheck>(), arg4, arg5);
        let v1 = Destination{dummy_field: false};
        0x2::dynamic_field::add<Destination, address>(0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::uid_mut<MainnetCheck>(&mut v0, 0x1::internal::permit<MainnetCheck>()), v1, arg3);
        0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session::share<MainnetCheck>(v0);
    }

    // decompiled from Move bytecode v7
}

