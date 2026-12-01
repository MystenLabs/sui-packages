module 0x5a6cca1240367f147e511f9a26603412f79b5ea30b1cc9ad2dd2ce173c779037::proxy {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
        proxy_id: 0x2::object::ID,
    }

    struct SharedBMProxy has key {
        id: 0x2::object::UID,
        balance_manager_id: 0x2::object::ID,
        deposit_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap,
        trade_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap,
        withdraw_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap,
        traders: 0x2::vec_set::VecSet<address>,
        paused: bool,
    }

    public fun add_trader(arg0: &mut SharedBMProxy, arg1: &AdminCap, arg2: address) {
        assert!(arg1.proxy_id == 0x2::object::id<SharedBMProxy>(arg0), 1);
        if (!0x2::vec_set::contains<address>(&arg0.traders, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.traders, arg2);
        };
    }

    fun assert_authorized(arg0: &SharedBMProxy, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 4);
        assert!(0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(arg1) == arg0.balance_manager_id, 2);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0x2::vec_set::contains<address>(&arg0.traders, &v0), 3);
    }

    fun assert_not_deep<T0>() {
        assert!(0x1::type_name::get<T0>() != 0x1::type_name::get<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(), 5);
    }

    public fun balance_manager_id(arg0: &SharedBMProxy) : 0x2::object::ID {
        arg0.balance_manager_id
    }

    public fun create_and_share(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: vector<address>, arg2: &mut 0x2::tx_context::TxContext) : AdminCap {
        let v0 = 0x2::vec_set::empty<address>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg1)) {
            let v2 = *0x1::vector::borrow<address>(&arg1, v1);
            if (!0x2::vec_set::contains<address>(&v0, &v2)) {
                0x2::vec_set::insert<address>(&mut v0, v2);
            };
            v1 = v1 + 1;
        };
        let v3 = 0x2::object::new(arg2);
        let v4 = SharedBMProxy{
            id                 : v3,
            balance_manager_id : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(arg0),
            deposit_cap        : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_deposit_cap(arg0, arg2),
            trade_cap          : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_trade_cap(arg0, arg2),
            withdraw_cap       : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_withdraw_cap(arg0, arg2),
            traders            : v0,
            paused             : false,
        };
        0x2::transfer::share_object<SharedBMProxy>(v4);
        AdminCap{
            id       : 0x2::object::new(arg2),
            proxy_id : 0x2::object::uid_to_inner(&v3),
        }
    }

    public fun deposit<T0>(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        assert_authorized(arg0, arg1, arg3);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T0>(arg1, &arg0.deposit_cap, arg2, arg3);
    }

    public fun deposit_balance<T0>(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: 0x2::balance::Balance<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        assert_authorized(arg0, arg1, arg3);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T0>(arg1, &arg0.deposit_cap, 0x2::coin::from_balance<T0>(arg2, arg3), arg3);
    }

    public fun generate_proof(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::tx_context::TxContext) : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeProof {
        assert_authorized(arg0, arg1, arg2);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg1, &arg0.trade_cap, arg2)
    }

    public fun is_paused(arg0: &SharedBMProxy) : bool {
        arg0.paused
    }

    public fun is_trader(arg0: &SharedBMProxy, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.traders, &arg1)
    }

    public fun remove_trader(arg0: &mut SharedBMProxy, arg1: &AdminCap, arg2: address) {
        assert!(arg1.proxy_id == 0x2::object::id<SharedBMProxy>(arg0), 1);
        if (0x2::vec_set::contains<address>(&arg0.traders, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg0.traders, &arg2);
        };
    }

    public fun set_paused(arg0: &mut SharedBMProxy, arg1: &AdminCap, arg2: bool) {
        assert!(arg1.proxy_id == 0x2::object::id<SharedBMProxy>(arg0), 1);
        arg0.paused = arg2;
    }

    public fun withdraw_all<T0>(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_authorized(arg0, arg1, arg2);
        assert_not_deep<T0>();
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1);
        if (v0 == 0) {
            0x2::coin::zero<T0>(arg2)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T0>(arg1, &arg0.withdraw_cap, v0, arg2)
        }
    }

    public fun withdraw_all_to_balance<T0>(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        assert_authorized(arg0, arg1, arg2);
        assert_not_deep<T0>();
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1);
        if (v0 == 0) {
            0x2::balance::zero<T0>()
        } else {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T0>(arg1, &arg0.withdraw_cap, v0, arg2))
        }
    }

    // decompiled from Move bytecode v6
}

