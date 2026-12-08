module 0xc9284063f4024881c62237bb1b1f989b5ef92b5d7132da61b54393fe460b0b68::settle {
    struct ArbProfitEvent has copy, drop {
        sender: address,
        profit: u64,
        coin_type: 0x1::type_name::TypeName,
    }

    public fun balance_value_u128<T0>(arg0: &0x2::balance::Balance<T0>) : u128 {
        (0x2::balance::value<T0>(arg0) as u128)
    }

    public fun destroy_or_send_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: bool, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return
        };
        if (arg1) {
            0x2::coin::send_funds<T0>(0x2::coin::from_balance<T0>(arg0, arg2), 0x2::tx_context::sender(arg2));
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), 0x2::tx_context::sender(arg2));
        };
    }

    public fun destroy_or_send_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: bool, arg2: &mut 0x2::tx_context::TxContext) {
        destroy_or_send_balance<T0>(0x2::coin::into_balance<T0>(arg0), arg1, arg2);
    }

    public fun destroy_zero_coin_and_into_balance<T0, T1>(arg0: 0x2::coin::Coin<T0>, arg1: 0x2::coin::Coin<T1>) : 0x2::balance::Balance<T1> {
        0x2::coin::destroy_zero<T0>(arg0);
        0x2::coin::into_balance<T1>(arg1)
    }

    public fun finish_deepbook_to_balance<T0, T1, T2>(arg0: 0x2::coin::Coin<T0>, arg1: 0x2::coin::Coin<T1>, arg2: 0x2::coin::Coin<T2>) : 0x2::balance::Balance<T1> {
        0x2::coin::destroy_zero<T0>(arg0);
        0x2::coin::destroy_zero<T2>(arg2);
        0x2::coin::into_balance<T1>(arg1)
    }

    public fun settle_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 2001);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return
        };
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = ArbProfitEvent{
            sender    : v1,
            profit    : v0,
            coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<ArbProfitEvent>(v2);
        if (arg2) {
            0x2::coin::send_funds<T0>(0x2::coin::from_balance<T0>(arg0, arg3), v1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg3), v1);
        };
    }

    public fun settle_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        settle_balance<T0>(0x2::coin::into_balance<T0>(arg0), arg1, arg2, arg3);
    }

    public fun settle_principal_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 2002);
        let v1 = v0 - arg1;
        assert!(v1 >= arg2, 2001);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return
        };
        let v2 = 0x2::tx_context::sender(arg4);
        let v3 = ArbProfitEvent{
            sender    : v2,
            profit    : v1,
            coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<ArbProfitEvent>(v3);
        if (arg3) {
            0x2::coin::send_funds<T0>(0x2::coin::from_balance<T0>(arg0, arg4), v2);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg4), v2);
        };
    }

    public fun split_repay_and_check_profit<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 2002);
        assert!(v0 - arg1 >= arg2, 2001);
        (0x2::balance::split<T0>(&mut arg0, arg1), arg0)
    }

    public fun split_repay_coin_and_settle<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::coin::value<T0>(&arg0) >= arg1, 2002);
        let v0 = 0x2::coin::split<T0>(&mut arg0, arg1, arg4);
        settle_coin<T0>(arg0, arg2, arg3, arg4);
        v0
    }

    public fun u64_to_u128(arg0: u64) : u128 {
        (arg0 as u128)
    }

    // decompiled from Move bytecode v7
}

