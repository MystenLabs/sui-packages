module 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::winddown {
    struct WinddownSweepEvent has copy, drop {
        reserve: 0x2::object::ID,
        coin_type: 0x1::string::String,
        supply_amount: u64,
        fee_amount: u64,
        available_amount_recorded: u64,
        recipient: address,
    }

    public fun sweep_reserve<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::assert_current_version(arg1);
        let (v0, v1) = 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::winddown_take_balances<T0, T1>(arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v3, arg3), @0x7e2cf02c692715cbf3416df4c82360b2aee73fa07674fe87e97aafae0b64b7c2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v2, arg3), @0x7e2cf02c692715cbf3416df4c82360b2aee73fa07674fe87e97aafae0b64b7c2);
        let v4 = WinddownSweepEvent{
            reserve                   : 0x2::object::id<0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>>(arg2),
            coin_type                 : 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::utils::get_type<T1>(),
            supply_amount             : 0x2::balance::value<T1>(&v3),
            fee_amount                : 0x2::balance::value<T1>(&v2),
            available_amount_recorded : 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::available_amount<T0, T1>(arg2),
            recipient                 : @0x7e2cf02c692715cbf3416df4c82360b2aee73fa07674fe87e97aafae0b64b7c2,
        };
        0x2::event::emit<WinddownSweepEvent>(v4);
    }

    // decompiled from Move bytecode v6
}

