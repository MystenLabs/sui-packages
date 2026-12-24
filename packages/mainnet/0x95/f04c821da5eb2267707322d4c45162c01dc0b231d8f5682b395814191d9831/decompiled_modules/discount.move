module 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount {
    struct Account has key {
        id: 0x2::object::UID,
        version: u64,
        manager: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager,
        trade_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap,
        deposit_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap,
        withdraw_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap,
        collected: 0x2::bag::Bag,
    }

    struct AccountCap has key {
        id: 0x2::object::UID,
        account_id: 0x2::object::ID,
    }

    struct FeePaid has copy, drop {
        account_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        deep_paid: u64,
        coin: 0x1::type_name::TypeName,
        charged: u64,
    }

    struct Withdrawn has copy, drop {
        account_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        sender: address,
    }

    fun swap<T0, T1>(arg0: &mut Account, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, u64) {
        assert_version(arg0);
        let v0 = 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>();
        assert!(0x1::type_name::with_defining_ids<T0>() != v0 && 0x1::type_name::with_defining_ids<T1>() != v0, 13835621932948848646);
        let v1 = &mut arg0.manager;
        let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v1);
        let (v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quantity_with_manager<T0, T1>(arg1, v1, &mut arg0.trade_cap, &mut arg0.deposit_cap, &mut arg0.withdraw_cap, arg2, arg3, arg4, arg5, arg6);
        (v3, v4, v2 - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v1))
    }

    fun assert_cap(arg0: &Account, arg1: &AccountCap) {
        assert!(arg1.account_id == 0x2::object::id<Account>(arg0), 13835059244988170242);
        assert_version(arg0);
    }

    fun assert_version(arg0: &Account) {
        assert!(arg0.version == 1, 13835340707080110084);
    }

    fun collect<T0, T1, T2>(arg0: &mut Account, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2::balance::Balance<T2>, arg3: u64, arg4: u64, arg5: u64) {
        if (arg3 == 0) {
            return
        };
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order_deep_price<T0, T1>(arg1);
        let v1 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::asset_is_base(&v0)) {
            arg4
        } else {
            arg5
        };
        let v2 = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::charge::in_output(0x2::balance::value<T2>(arg2), arg3, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::deep_per_asset(&v0), v1);
        let v3 = 0x1::type_name::with_defining_ids<T2>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.collected, v3)) {
            0x2::balance::join<T2>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut arg0.collected, v3), 0x2::balance::split<T2>(arg2, v2));
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut arg0.collected, v3, 0x2::balance::split<T2>(arg2, v2));
        };
        let v4 = FeePaid{
            account_id : 0x2::object::id<Account>(arg0),
            pool_id    : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1),
            deep_paid  : arg3,
            coin       : v3,
            charged    : v2,
        };
        0x2::event::emit<FeePaid>(v4);
    }

    public fun collected<T0>(arg0: &Account) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.collected, v0)) {
            0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.collected, v0))
        } else {
            0
        }
    }

    public fun deep_available(arg0: &Account) : u64 {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg0.manager)
    }

    public fun deposit_deep(arg0: &mut Account, arg1: 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg0.manager, &mut arg0.deposit_cap, arg1, arg2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::new(arg0);
        let v1 = Account{
            id           : 0x2::object::new(arg0),
            version      : 1,
            manager      : v0,
            trade_cap    : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_trade_cap(&mut v0, arg0),
            deposit_cap  : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_deposit_cap(&mut v0, arg0),
            withdraw_cap : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_withdraw_cap(&mut v0, arg0),
            collected    : 0x2::bag::new(arg0),
        };
        let v2 = AccountCap{
            id         : 0x2::object::new(arg0),
            account_id : 0x2::object::id<Account>(&v1),
        };
        0x2::transfer::transfer<AccountCap>(v2, 0x2::tx_context::sender(arg0));
        0x2::transfer::share_object<Account>(v1);
    }

    public fun manager_id(arg0: &Account) : 0x2::object::ID {
        0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(&arg0.manager)
    }

    public fun migrate(arg0: &AccountCap, arg1: &mut Account) {
        assert!(arg0.account_id == 0x2::object::id<Account>(arg1), 13835058476189024258);
        assert!(arg1.version < 1, 13836465855368200204);
        arg1.version = 1;
    }

    public fun stake<T0, T1>(arg0: &AccountCap, arg1: &mut Account, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_cap(arg1, arg0);
        let v0 = &mut arg1.manager;
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(v0, &mut arg1.trade_cap, arg4);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::stake<T0, T1>(arg2, v0, &v1, arg3, arg4);
    }

    public(friend) fun swap_forward<T0, T1>(arg0: &mut Account, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::coin::from_balance<T0>(arg2, arg5);
        let v1 = 0x2::coin::zero<T1>(arg5);
        let (v2, v3, v4) = swap<T0, T1>(arg0, arg1, v0, v1, arg3, arg4, arg5);
        let v5 = v3;
        let v6 = v2;
        let v7 = 0x2::coin::into_balance<T1>(v5);
        let v8 = &mut v7;
        collect<T0, T1, T1>(arg0, arg1, v8, v4, 0x2::balance::value<T0>(&arg2) - 0x2::coin::value<T0>(&v6), 0x2::coin::value<T1>(&v5));
        (0x2::coin::into_balance<T0>(v6), v7)
    }

    public(friend) fun swap_reverse<T0, T1>(arg0: &mut Account, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::coin::zero<T0>(arg5);
        let v1 = 0x2::coin::from_balance<T1>(arg2, arg5);
        let (v2, v3, v4) = swap<T0, T1>(arg0, arg1, v0, v1, arg3, arg4, arg5);
        let v5 = v3;
        let v6 = v2;
        let v7 = 0x2::coin::into_balance<T0>(v6);
        let v8 = &mut v7;
        collect<T0, T1, T0>(arg0, arg1, v8, v4, 0x2::coin::value<T0>(&v6), 0x2::balance::value<T1>(&arg2) - 0x2::coin::value<T1>(&v5));
        (0x2::coin::into_balance<T1>(v5), v7)
    }

    public fun transfer_account_cap(arg0: AccountCap, arg1: address) {
        assert!(arg1 != @0x0, 13835902875349745672);
        0x2::transfer::transfer<AccountCap>(arg0, arg1);
    }

    public fun unstake<T0, T1>(arg0: &AccountCap, arg1: &mut Account, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::tx_context::TxContext) {
        assert_cap(arg1, arg0);
        let v0 = &mut arg1.manager;
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(v0, &mut arg1.trade_cap, arg3);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::unstake<T0, T1>(arg2, v0, &v1, arg3);
    }

    public fun version(arg0: &Account) : u64 {
        arg0.version
    }

    public fun withdraw_collected<T0>(arg0: &AccountCap, arg1: &mut Account, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_cap(arg1, arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg1.collected, v0), 13836184620909527050);
        let v1 = 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg1.collected, v0);
        let v2 = Withdrawn{
            account_id : 0x2::object::id<Account>(arg1),
            coin       : v0,
            amount     : 0x2::balance::value<T0>(&v1),
            sender     : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Withdrawn>(v2);
        0x2::coin::from_balance<T0>(v1, arg2)
    }

    public fun withdraw_deep(arg0: &AccountCap, arg1: &mut Account, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP> {
        assert_cap(arg1, arg0);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&mut arg1.manager, &mut arg1.withdraw_cap, arg2, arg3);
        let v1 = Withdrawn{
            account_id : 0x2::object::id<Account>(arg1),
            coin       : 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(),
            amount     : 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v0),
            sender     : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Withdrawn>(v1);
        v0
    }

    // decompiled from Move bytecode v7
}

