module 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault {
    struct Vault has key {
        id: 0x2::object::UID,
        owner: address,
        crew: 0x2::vec_set::VecSet<address>,
        coins: 0x2::bag::Bag,
    }

    public(friend) fun join<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.coins, v0)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.coins, v0), arg1);
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.coins, v0, arg1);
        };
    }

    public(friend) fun split<T0>(arg0: &mut Vault, arg1: u64) : 0x2::balance::Balance<T0> {
        0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.coins, 0x1::type_name::with_original_ids<T0>()), arg1)
    }

    public fun value<T0>(arg0: &Vault) : u64 {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.coins, v0)) {
            0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.coins, v0))
        } else {
            0
        }
    }

    public(friend) fun check_crew(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.owner || 0x2::vec_set::contains<address>(&arg0.crew, &v0), 2);
    }

    fun check_owner(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault{
            id    : 0x2::object::new(arg0),
            owner : 0x2::tx_context::sender(arg0),
            crew  : 0x2::vec_set::empty<address>(),
            coins : 0x2::bag::new(arg0),
        };
        0x2::transfer::share_object<Vault>(v0);
    }

    public fun deposit<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        join<T0>(arg0, arg1);
    }

    public fun set_crew(arg0: &mut Vault, arg1: vector<address>, arg2: &0x2::tx_context::TxContext) {
        check_owner(arg0, arg2);
        arg0.crew = 0x2::vec_set::from_keys<address>(arg1);
    }

    public fun withdraw<T0>(arg0: &mut Vault, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        check_owner(arg0, arg2);
        0x2::balance::send_funds<T0>(split<T0>(arg0, arg1), 0x2::tx_context::sender(arg2));
    }

    // decompiled from Move bytecode v7
}

