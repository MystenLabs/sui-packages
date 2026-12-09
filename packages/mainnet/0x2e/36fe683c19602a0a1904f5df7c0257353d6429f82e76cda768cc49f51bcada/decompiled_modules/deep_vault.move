module 0x2e36fe683c19602a0a1904f5df7c0257353d6429f82e76cda768cc49f51bcada::deep_vault {
    struct DeepVaultAdminCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct DeepFeeVault has key {
        id: 0x2::object::UID,
        deep: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>,
        operators: vector<address>,
        max_fee_per_loan: u64,
    }

    struct DeepFeeLoan {
        vault_id: 0x2::object::ID,
        borrowed: u64,
    }

    public fun add_operator(arg0: &DeepVaultAdminCap, arg1: &mut DeepFeeVault, arg2: address) {
        assert!(arg0.vault_id == 0x2::object::id<DeepFeeVault>(arg1), 302);
        if (!0x1::vector::contains<address>(&arg1.operators, &arg2)) {
            0x1::vector::push_back<address>(&mut arg1.operators, arg2);
        };
    }

    public fun available_deep(arg0: &DeepFeeVault) : u64 {
        0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg0.deep)
    }

    public fun borrow_deep(arg0: &mut DeepFeeVault, arg1: u64, arg2: &0x2::tx_context::TxContext) : (0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, DeepFeeLoan) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0x1::vector::contains<address>(&arg0.operators, &v0), 303);
        let v1 = if (arg1 <= arg0.max_fee_per_loan) {
            arg1
        } else {
            arg0.max_fee_per_loan
        };
        let v2 = 0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg0.deep);
        let v3 = if (v1 <= v2) {
            v1
        } else {
            v2
        };
        let v4 = DeepFeeLoan{
            vault_id : 0x2::object::id<DeepFeeVault>(arg0),
            borrowed : v3,
        };
        (0x2::balance::split<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg0.deep, v3), v4)
    }

    public fun create_vault(arg0: address, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::empty<address>();
        0x1::vector::push_back<address>(&mut v0, arg0);
        let v1 = if (arg1 > 0) {
            arg1
        } else {
            2000000
        };
        let v2 = 0x2::object::new(arg2);
        let v3 = DeepVaultAdminCap{
            id       : 0x2::object::new(arg2),
            vault_id : 0x2::object::uid_to_inner(&v2),
        };
        let v4 = DeepFeeVault{
            id               : v2,
            deep             : 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(),
            operators        : v0,
            max_fee_per_loan : v1,
        };
        0x2::transfer::share_object<DeepFeeVault>(v4);
        0x2::transfer::public_transfer<DeepVaultAdminCap>(v3, 0x2::tx_context::sender(arg2));
    }

    public fun deposit_deep(arg0: &mut DeepFeeVault, arg1: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        0x2::balance::join<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg0.deep, arg1);
    }

    public fun deposit_deep_coin(arg0: &mut DeepFeeVault, arg1: 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        0x2::balance::join<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg0.deep, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1));
    }

    public fun max_fee_per_loan(arg0: &DeepFeeVault) : u64 {
        arg0.max_fee_per_loan
    }

    public fun remove_operator(arg0: &DeepVaultAdminCap, arg1: &mut DeepFeeVault, arg2: address) {
        assert!(arg0.vault_id == 0x2::object::id<DeepFeeVault>(arg1), 302);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg1.operators, &arg2);
        if (v0) {
            0x1::vector::swap_remove<address>(&mut arg1.operators, v1);
        };
    }

    public fun repay_deep(arg0: &mut DeepFeeVault, arg1: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg2: DeepFeeLoan) {
        let DeepFeeLoan {
            vault_id : v0,
            borrowed : v1,
        } = arg2;
        assert!(0x2::object::id<DeepFeeVault>(arg0) == v0, 301);
        let v2 = 0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg1);
        let v3 = if (v1 > v2) {
            v1 - v2
        } else {
            0
        };
        assert!(v3 <= arg0.max_fee_per_loan, 304);
        0x2::balance::join<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg0.deep, arg1);
    }

    public fun set_max_fee_per_loan(arg0: &DeepVaultAdminCap, arg1: &mut DeepFeeVault, arg2: u64) {
        assert!(arg0.vault_id == 0x2::object::id<DeepFeeVault>(arg1), 302);
        arg1.max_fee_per_loan = arg2;
    }

    public fun withdraw_deep(arg0: &DeepVaultAdminCap, arg1: &mut DeepFeeVault, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP> {
        assert!(arg0.vault_id == 0x2::object::id<DeepFeeVault>(arg1), 302);
        let v0 = 0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg1.deep);
        let v1 = if (arg2 <= v0) {
            arg2
        } else {
            v0
        };
        0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::balance::split<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg1.deep, v1), arg3)
    }

    // decompiled from Move bytecode v7
}

