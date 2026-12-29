module 0x183835adb0047327aa46b09e0323908bffe668650d68d5c8818918717c8e4b35::vault {
    struct Vault has key {
        id: 0x2::object::UID,
        admin: address,
        operators: 0x2::vec_set::VecSet<address>,
        paused: bool,
    }

    struct VaultKey has copy, drop, store {
        coin_type: 0x1::type_name::TypeName,
    }

    public fun withdraw_all<T0>(arg0: &mut Vault, arg1: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        assert_not_sui<T0>();
        assert_admin(arg0, arg1);
        let v0 = VaultKey{coin_type: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0)) {
            return 0x2::balance::zero<T0>()
        };
        0x2::balance::withdraw_all<T0>(0x2::dynamic_field::borrow_mut<VaultKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v0))
    }

    public fun add_operator(arg0: &mut Vault, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        if (!0x2::vec_set::contains<address>(&arg0.operators, &arg1)) {
            0x2::vec_set::insert<address>(&mut arg0.operators, arg1);
        };
    }

    fun assert_admin(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.admin, 101);
    }

    fun assert_not_sui<T0>() {
        assert!(0x1::type_name::with_defining_ids<T0>() != 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 104);
    }

    fun assert_operator(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 103);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.admin || 0x2::vec_set::contains<address>(&arg0.operators, &v0), 102);
    }

    public fun balance_of<T0>(arg0: &Vault) : u64 {
        assert_not_sui<T0>();
        let v0 = VaultKey{coin_type: 0x1::type_name::with_defining_ids<T0>()};
        if (0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0)) {
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<VaultKey, 0x2::balance::Balance<T0>>(&arg0.id, v0))
        } else {
            0
        }
    }

    public fun create_vault(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = Vault{
            id        : 0x2::object::new(arg0),
            admin     : v0,
            operators : 0x2::vec_set::singleton<address>(v0),
            paused    : false,
        };
        0x2::transfer::share_object<Vault>(v1);
    }

    public fun deposit<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_not_sui<T0>();
        assert_operator(arg0, arg2);
        deposit_inner<T0>(arg0, arg1);
    }

    fun deposit_inner<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        let v0 = VaultKey{coin_type: 0x1::type_name::with_defining_ids<T0>()};
        if (0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0)) {
            0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<VaultKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v0), arg1);
        } else {
            0x2::dynamic_field::add<VaultKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v0, arg1);
        };
    }

    public fun is_paused(arg0: &Vault) : bool {
        arg0.paused
    }

    public fun remove_operator(arg0: &mut Vault, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        if (0x2::vec_set::contains<address>(&arg0.operators, &arg1)) {
            0x2::vec_set::remove<address>(&mut arg0.operators, &arg1);
        };
    }

    public fun set_paused(arg0: &mut Vault, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        arg0.paused = arg1;
    }

    public fun settle_return<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_not_sui<T0>();
        assert_operator(arg0, arg4);
        let v0 = (0x2::balance::value<T0>(&arg1) as u128);
        let v1 = (arg2 as u128);
        assert!(v0 > v1 && v0 >= v1 + (arg3 as u128), 106);
        deposit_inner<T0>(arg0, arg1);
    }

    public fun withdraw<T0>(arg0: &mut Vault, arg1: u64, arg2: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        assert_not_sui<T0>();
        assert_operator(arg0, arg2);
        if (arg1 == 0) {
            return 0x2::balance::zero<T0>()
        };
        let v0 = VaultKey{coin_type: 0x1::type_name::with_defining_ids<T0>()};
        assert!(0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0), 105);
        let v1 = 0x2::dynamic_field::borrow_mut<VaultKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v0);
        assert!(0x2::balance::value<T0>(v1) >= arg1, 105);
        0x2::balance::split<T0>(v1, arg1)
    }

    // decompiled from Move bytecode v7
}

