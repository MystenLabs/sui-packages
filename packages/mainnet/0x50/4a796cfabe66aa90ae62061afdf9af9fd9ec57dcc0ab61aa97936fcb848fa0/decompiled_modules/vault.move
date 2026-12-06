module 0x504a796cfabe66aa90ae62061afdf9af9fd9ec57dcc0ab61aa97936fcb848fa0::vault {
    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        manager: address,
        funds: 0x2::balance::Balance<T0>,
        credits: 0x2::table::Table<address, u64>,
    }

    public fun balance<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun create<T0>(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault<T0>{
            id      : 0x2::object::new(arg0),
            manager : 0x2::tx_context::sender(arg0),
            funds   : 0x2::balance::zero<T0>(),
            credits : 0x2::table::new<address, u64>(arg0),
        };
        0x2::transfer::share_object<Vault<T0>>(v0);
    }

    public fun credit_of<T0>(arg0: &Vault<T0>, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.credits, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.credits, arg1)
        } else {
            0
        }
    }

    public fun deposit<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        0x2::balance::join<T0>(&mut arg0.funds, 0x2::coin::into_balance<T0>(arg1));
        if (0x2::table::contains<address, u64>(&arg0.credits, v0)) {
            let v1 = 0x2::table::borrow_mut<address, u64>(&mut arg0.credits, v0);
            *v1 = *v1 + 0x2::coin::value<T0>(&arg1);
        } else {
            0x2::table::add<address, u64>(&mut arg0.credits, v0, 0x2::coin::value<T0>(&arg1));
        };
    }

    public fun fund_uncredited<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.funds, 0x2::coin::into_balance<T0>(arg1));
    }

    public fun set_manager<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.manager, 0);
        arg0.manager = arg1;
    }

    public fun withdraw_all_funds_for_user<T0>(arg0: &mut Vault<T0>, arg1: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.funds, *0x2::table::borrow<address, u64>(&arg0.credits, 0x2::tx_context::sender(arg1))), arg1)
    }

    // decompiled from Move bytecode v7
}

