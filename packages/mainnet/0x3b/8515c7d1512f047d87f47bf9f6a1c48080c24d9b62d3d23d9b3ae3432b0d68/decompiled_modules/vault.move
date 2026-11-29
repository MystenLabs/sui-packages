module 0x3b8515c7d1512f047d87f47bf9f6a1c48080c24d9b62d3d23d9b3ae3432b0d68::vault {
    struct Policy has key {
        id: 0x2::object::UID,
        operator: address,
        receiver: address,
        withdraw_authority: address,
        revision: u64,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        policy_id: 0x2::object::ID,
        balance: 0x2::balance::Balance<T0>,
    }

    struct VaultCreated has copy, drop {
        vault_id: 0x2::object::ID,
        policy_id: 0x2::object::ID,
    }

    struct Deposited<phantom T0> has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
    }

    struct Withdrawn<phantom T0> has copy, drop {
        vault_id: 0x2::object::ID,
        receiver: address,
        amount: u64,
    }

    struct RolesChanged has copy, drop {
        policy_id: 0x2::object::ID,
        revision: u64,
        operator: address,
        receiver: address,
        withdraw_authority: address,
    }

    public fun value<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun operator(arg0: &Policy) : address {
        arg0.operator
    }

    public fun receiver(arg0: &Policy) : address {
        arg0.receiver
    }

    public fun withdraw_authority(arg0: &Policy) : address {
        arg0.withdraw_authority
    }

    fun assert_operator(arg0: &Policy, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.operator || v0 == arg0.withdraw_authority, 100);
    }

    fun assert_policy<T0>(arg0: &Policy, arg1: &Vault<T0>) {
        assert!(arg1.policy_id == 0x2::object::id<Policy>(arg0), 103);
    }

    fun assert_roles(arg0: address, arg1: address, arg2: address) {
        let v0 = if (arg0 != @0x0) {
            if (arg1 != @0x0) {
                arg2 != @0x0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 108);
        let v1 = if (arg0 != arg1) {
            if (arg0 != arg2) {
                arg1 != arg2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 108);
    }

    public fun create_vault<T0>(arg0: &Policy, arg1: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = new_vault<T0>(arg0, arg1);
        let v1 = 0x2::object::id<Vault<T0>>(&v0);
        let v2 = VaultCreated{
            vault_id  : v1,
            policy_id : 0x2::object::id<Policy>(arg0),
        };
        0x2::event::emit<VaultCreated>(v2);
        0x2::transfer::share_object<Vault<T0>>(v0);
        v1
    }

    public fun deposit<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg1));
        let v0 = Deposited<T0>{
            vault_id : 0x2::object::id<Vault<T0>>(arg0),
            amount   : 0x2::coin::value<T0>(&arg1),
        };
        0x2::event::emit<Deposited<T0>>(v0);
    }

    public fun deposit_at_least<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64) {
        assert!(0x2::coin::value<T0>(&arg1) >= arg2, 110);
        deposit<T0>(arg0, arg1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x3b8515c7d1512f047d87f47bf9f6a1c48080c24d9b62d3d23d9b3ae3432b0d68::deployment::operator();
        assert!(0x2::tx_context::sender(arg0) == v0, 100);
        0x2::transfer::share_object<Policy>(new_policy(v0, 0x3b8515c7d1512f047d87f47bf9f6a1c48080c24d9b62d3d23d9b3ae3432b0d68::deployment::receiver(), 0x3b8515c7d1512f047d87f47bf9f6a1c48080c24d9b62d3d23d9b3ae3432b0d68::deployment::withdraw_authority(), arg0));
    }

    fun new_policy(arg0: address, arg1: address, arg2: address, arg3: &mut 0x2::tx_context::TxContext) : Policy {
        assert_roles(arg0, arg1, arg2);
        Policy{
            id                 : 0x2::object::new(arg3),
            operator           : arg0,
            receiver           : arg1,
            withdraw_authority : arg2,
            revision           : 0,
        }
    }

    fun new_vault<T0>(arg0: &Policy, arg1: &mut 0x2::tx_context::TxContext) : Vault<T0> {
        assert_operator(arg0, arg1);
        Vault<T0>{
            id        : 0x2::object::new(arg1),
            policy_id : 0x2::object::id<Policy>(arg0),
            balance   : 0x2::balance::zero<T0>(),
        }
    }

    public fun policy_id<T0>(arg0: &Vault<T0>) : 0x2::object::ID {
        arg0.policy_id
    }

    fun record_roles(arg0: &mut Policy) {
        arg0.revision = arg0.revision + 1;
        let v0 = RolesChanged{
            policy_id          : 0x2::object::id<Policy>(arg0),
            revision           : arg0.revision,
            operator           : arg0.operator,
            receiver           : arg0.receiver,
            withdraw_authority : arg0.withdraw_authority,
        };
        0x2::event::emit<RolesChanged>(v0);
    }

    public fun revision(arg0: &Policy) : u64 {
        arg0.revision
    }

    public fun set_operator(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.withdraw_authority, 102);
        assert_roles(arg1, arg0.receiver, arg0.withdraw_authority);
        arg0.operator = arg1;
        record_roles(arg0);
    }

    public fun set_receiver(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.withdraw_authority, 102);
        assert_roles(arg0.operator, arg1, arg0.withdraw_authority);
        arg0.receiver = arg1;
        record_roles(arg0);
    }

    public fun set_withdraw_authority(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.withdraw_authority, 102);
        assert_roles(arg0.operator, arg0.receiver, arg1);
        arg0.withdraw_authority = arg1;
        record_roles(arg0);
    }

    public fun withdraw<T0>(arg0: &Policy, arg1: &mut Vault<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert_policy<T0>(arg0, arg1);
        assert!(0x2::tx_context::sender(arg3) == arg0.withdraw_authority, 102);
        assert!(arg2 > 0, 105);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg1.balance, arg2, arg3), arg0.receiver);
        let v0 = Withdrawn<T0>{
            vault_id : 0x2::object::id<Vault<T0>>(arg1),
            receiver : arg0.receiver,
            amount   : arg2,
        };
        0x2::event::emit<Withdrawn<T0>>(v0);
    }

    // decompiled from Move bytecode v7
}

