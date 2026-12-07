module 0x7515854d4220b8c4981b9f2b116c22e1a01ead81813683356b5c268d32c211c1::vault {
    struct Vault has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        executors: 0x2::vec_set::VecSet<address>,
        pools: 0x2::bag::Bag,
        last_loan_tx: vector<u8>,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
    }

    struct Reserve<phantom T0> has store {
        funds: 0x2::balance::Balance<T0>,
        max_loan: u64,
        fee_ppm: u64,
        min_profit: u64,
    }

    struct LoanReceipt<phantom T0> {
        vault: 0x2::object::ID,
        principal: u64,
        fee: u64,
        minimum_return: u64,
    }

    struct Repaid has copy, drop {
        vault: 0x2::object::ID,
        base: 0x1::type_name::TypeName,
        executor: address,
        principal: u64,
        fee: u64,
        returned: u64,
    }

    struct ProfitDeposited has copy, drop {
        vault: 0x2::object::ID,
        base: 0x1::type_name::TypeName,
        executor: address,
        amount: u64,
    }

    public fun borrow<T0>(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, LoanReceipt<T0>) {
        assert!(arg0.version == 1, 7);
        assert!(!arg0.paused, 2);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0x2::vec_set::contains<address>(&arg0.executors, &v0), 1);
        assert!(arg0.last_loan_tx != *0x2::tx_context::digest(arg4), 6);
        arg0.last_loan_tx = *0x2::tx_context::digest(arg4);
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, 0x1::type_name::with_defining_ids<T0>());
        let v2 = if (arg1 > 0) {
            if (arg1 <= v1.max_loan) {
                arg1 <= 0x2::balance::value<T0>(&v1.funds)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 3);
        let v3 = ((((arg1 as u128) * (v1.fee_ppm as u128) + 1000000 - 1) / 1000000) as u64);
        let v4 = 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v1.funds, arg1), arg4);
        let v5 = LoanReceipt<T0>{
            vault          : 0x2::object::id<Vault>(arg0),
            principal      : arg1,
            fee            : v3,
            minimum_return : arg1 + v3 + arg2 + 0x1::u64::max(arg3, v1.min_profit),
        };
        (v4, v5)
    }

    fun admin(arg0: &Vault, arg1: &AdminCap) {
        assert!(arg0.version == 1, 7);
        assert!(arg1.vault == 0x2::object::id<Vault>(arg0), 1);
    }

    public fun balance_of<T0>(arg0: &Vault) : u64 {
        0x2::balance::value<T0>(&0x2::bag::borrow<0x1::type_name::TypeName, Reserve<T0>>(&arg0.pools, 0x1::type_name::with_defining_ids<T0>()).funds)
    }

    public fun collect_profit<T0>(arg0: &mut Vault, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        admin(arg0, arg1);
        0x2::coin::from_balance<T0>(0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg2)), arg3)
    }

    public fun configure<T0>(arg0: &mut Vault, arg1: &AdminCap, arg2: u64, arg3: u64, arg4: u64) {
        admin(arg0, arg1);
        assert!(arg4 > 0 && (arg3 as u128) <= 1000000, 3);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.pools, v0)) {
            let v1 = Reserve<T0>{
                funds      : 0x2::balance::zero<T0>(),
                max_loan   : arg2,
                fee_ppm    : arg3,
                min_profit : arg4,
            };
            0x2::bag::add<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, v0, v1);
        } else {
            let v2 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, v0);
            v2.max_loan = arg2;
            v2.fee_ppm = arg3;
            v2.min_profit = arg4;
        };
    }

    public fun credit_profit<T0>(arg0: &Vault, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(arg0.version == 1, 7);
        assert!(arg2 > 0 && v0 >= arg2, 5);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.pools, v1), 3);
        0x2::balance::send_funds<T0>(0x2::coin::into_balance<T0>(arg1), 0x2::object::id_address<Vault>(arg0));
        let v2 = ProfitDeposited{
            vault    : 0x2::object::id<Vault>(arg0),
            base     : v1,
            executor : 0x2::tx_context::sender(arg3),
            amount   : v0,
        };
        0x2::event::emit<ProfitDeposited>(v2);
    }

    public fun deposit<T0>(arg0: &mut Vault, arg1: &AdminCap, arg2: 0x2::coin::Coin<T0>) {
        admin(arg0, arg1);
        0x2::balance::join<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, 0x1::type_name::with_defining_ids<T0>()).funds, 0x2::coin::into_balance<T0>(arg2));
    }

    public fun deposit_profit<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(arg0.version == 1, 7);
        assert!(arg2 > 0 && v0 >= arg2, 5);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        0x2::balance::join<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, v1).funds, 0x2::coin::into_balance<T0>(arg1));
        let v2 = ProfitDeposited{
            vault    : 0x2::object::id<Vault>(arg0),
            base     : v1,
            executor : 0x2::tx_context::sender(arg3),
            amount   : v0,
        };
        0x2::event::emit<ProfitDeposited>(v2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault{
            id           : 0x2::object::new(arg0),
            version      : 1,
            paused       : true,
            executors    : 0x2::vec_set::empty<address>(),
            pools        : 0x2::bag::new(arg0),
            last_loan_tx : b"",
        };
        let v1 = AdminCap{
            id    : 0x2::object::new(arg0),
            vault : 0x2::object::id<Vault>(&v0),
        };
        0x2::transfer::public_transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
        0x2::transfer::share_object<Vault>(v0);
    }

    public fun migrate_profit<T0>(arg0: &mut Vault, arg1: &AdminCap, arg2: u64) {
        admin(arg0, arg1);
        0x2::balance::send_funds<T0>(0x2::balance::split<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, 0x1::type_name::with_defining_ids<T0>()).funds, arg2), 0x2::object::id_address<Vault>(arg0));
    }

    public fun repay<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>, arg2: LoanReceipt<T0>, arg3: &0x2::tx_context::TxContext) {
        let LoanReceipt {
            vault          : v0,
            principal      : v1,
            fee            : v2,
            minimum_return : v3,
        } = arg2;
        assert!(0x2::object::id<Vault>(arg0) == v0, 4);
        let v4 = 0x2::coin::value<T0>(&arg1);
        assert!(v4 >= v3, 5);
        let v5 = 0x1::type_name::with_defining_ids<T0>();
        0x2::balance::join<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, v5).funds, 0x2::coin::into_balance<T0>(arg1));
        let v6 = Repaid{
            vault     : v0,
            base      : v5,
            executor  : 0x2::tx_context::sender(arg3),
            principal : v1,
            fee       : v2,
            returned  : v4,
        };
        0x2::event::emit<Repaid>(v6);
    }

    public fun set_executor(arg0: &mut Vault, arg1: &AdminCap, arg2: address, arg3: bool) {
        admin(arg0, arg1);
        if (arg3 && !0x2::vec_set::contains<address>(&arg0.executors, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.executors, arg2);
        } else if (!arg3 && 0x2::vec_set::contains<address>(&arg0.executors, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg0.executors, &arg2);
        };
    }

    public fun set_paused(arg0: &mut Vault, arg1: &AdminCap, arg2: bool) {
        admin(arg0, arg1);
        arg0.paused = arg2;
    }

    public fun withdraw<T0>(arg0: &mut Vault, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        admin(arg0, arg1);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Reserve<T0>>(&mut arg0.pools, 0x1::type_name::with_defining_ids<T0>()).funds, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

