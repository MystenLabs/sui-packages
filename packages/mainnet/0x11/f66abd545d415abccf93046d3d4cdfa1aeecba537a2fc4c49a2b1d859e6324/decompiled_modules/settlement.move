module 0x11f66abd545d415abccf93046d3d4cdfa1aeecba537a2fc4c49a2b1d859e6324::settlement {
    struct Guard<phantom T0> {
        owner: address,
        principal: u64,
        minimum_profit: u64,
        extra_cost_budget: u64,
    }

    struct Ticket<T0, phantom T1> {
        receipt: T0,
        guard: Guard<T1>,
        amount: u64,
        pool: 0x2::object::ID,
    }

    public fun begin_owned<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, Guard<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 > 0, 103);
        (arg0, new_guard<T0>(v0, arg1, arg2, arg3))
    }

    public fun begin_owned_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, Guard<T0>) {
        begin_owned<T0>(0x2::coin::into_balance<T0>(arg0), arg1, arg2, arg3)
    }

    public fun check_deadline(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 104);
    }

    public fun check_output<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 100);
    }

    public fun finish<T0>(arg0: 0x2::balance::Balance<T0>, arg1: Guard<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let Guard {
            owner             : v0,
            principal         : v1,
            minimum_profit    : v2,
            extra_cost_budget : v3,
        } = arg1;
        assert!(v0 == 0x2::tx_context::sender(arg2), 101);
        assert!(0x2::balance::value<T0>(&arg0) >= v1 + v2 + v3, 100);
        refund<T0>(arg0, arg2);
    }

    fun new_guard<T0>(arg0: u64, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) : Guard<T0> {
        Guard<T0>{
            owner             : 0x2::tx_context::sender(arg3),
            principal         : arg0,
            minimum_profit    : arg1,
            extra_cost_budget : arg2,
        }
    }

    public(friend) fun new_ticket<T0, T1>(arg0: T0, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) : Ticket<T0, T1> {
        Ticket<T0, T1>{
            receipt : arg0,
            guard   : new_guard<T1>(0, arg3, arg4, arg5),
            amount  : arg1,
            pool    : arg2,
        }
    }

    public(friend) fun refund<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg1), 0x2::tx_context::sender(arg1));
        };
    }

    public fun top_up<T0, T1>(arg0: &mut Ticket<T0, T1>, arg1: &mut 0x2::balance::Balance<T1>, arg2: 0x2::balance::Balance<T1>) {
        arg0.guard.principal = arg0.guard.principal + 0x2::balance::value<T1>(&arg2);
        0x2::balance::join<T1>(arg1, arg2);
    }

    public fun top_up_owned<T0>(arg0: &mut Guard<T0>, arg1: &mut 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>) {
        arg0.principal = arg0.principal + 0x2::balance::value<T0>(&arg2);
        0x2::balance::join<T0>(arg1, arg2);
    }

    public(friend) fun unpack<T0, T1>(arg0: Ticket<T0, T1>, arg1: 0x2::object::ID) : (T0, u64, Guard<T1>) {
        let Ticket {
            receipt : v0,
            guard   : v1,
            amount  : v2,
            pool    : v3,
        } = arg0;
        assert!(v3 == arg1, 102);
        (v0, v2, v1)
    }

    // decompiled from Move bytecode v7
}

