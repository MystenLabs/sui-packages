module 0x492752fd1cf7499f72dd32d89ccc67a2fbc0bfe952d8c030c085036acd2e1efa::fee_vault {
    struct FeeVault<phantom T0> has key {
        id: 0x2::object::UID,
        funds: 0x2::balance::Balance<T0>,
        borrowers: vector<address>,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
    }

    public fun borrow<T0>(arg0: &mut FeeVault<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0x1::vector::contains<address>(&arg0.borrowers, &v0), 101);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.funds, arg1), arg2)
    }

    public fun value<T0>(arg0: &FeeVault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    fun new<T0>(arg0: &mut 0x2::tx_context::TxContext) : (FeeVault<T0>, AdminCap) {
        let v0 = FeeVault<T0>{
            id        : 0x2::object::new(arg0),
            funds     : 0x2::balance::zero<T0>(),
            borrowers : vector[],
        };
        let v1 = AdminCap{
            id    : 0x2::object::new(arg0),
            vault : 0x2::object::id<FeeVault<T0>>(&v0),
        };
        (v0, v1)
    }

    public fun create<T0>(arg0: &mut 0x2::tx_context::TxContext) : AdminCap {
        let (v0, v1) = new<T0>(arg0);
        0x2::transfer::share_object<FeeVault<T0>>(v0);
        v1
    }

    public fun fund<T0>(arg0: &mut FeeVault<T0>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.funds, 0x2::coin::into_balance<T0>(arg1));
    }

    public fun refund_unused<T0>(arg0: &mut FeeVault<T0>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.funds, 0x2::coin::into_balance<T0>(arg1));
    }

    public fun set_borrower<T0>(arg0: &AdminCap, arg1: &mut FeeVault<T0>, arg2: address, arg3: bool) {
        assert!(arg0.vault == 0x2::object::id<FeeVault<T0>>(arg1), 100);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg1.borrowers, &arg2);
        if (arg3 && !v0) {
            0x1::vector::push_back<address>(&mut arg1.borrowers, arg2);
        } else if (!arg3 && v0) {
            0x1::vector::swap_remove<address>(&mut arg1.borrowers, v1);
        };
    }

    public fun vault_id(arg0: &AdminCap) : 0x2::object::ID {
        arg0.vault
    }

    public fun withdraw<T0>(arg0: &AdminCap, arg1: &mut FeeVault<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.vault == 0x2::object::id<FeeVault<T0>>(arg1), 100);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.funds, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

