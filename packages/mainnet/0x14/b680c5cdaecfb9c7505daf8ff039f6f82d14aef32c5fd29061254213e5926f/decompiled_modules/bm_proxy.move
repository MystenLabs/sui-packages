module 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy {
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
        allowed_pools: 0x2::vec_set::VecSet<0x2::object::ID>,
        max_deep_fee_per_trade: u64,
        paused: bool,
    }

    public fun add_allowed_pool(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: 0x2::object::ID) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg1.allowed_pools, &arg2)) {
            0x2::vec_set::insert<0x2::object::ID>(&mut arg1.allowed_pools, arg2);
        };
    }

    public fun add_trader(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: address) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        assert!(arg2 != @0x0, 1008);
        if (!0x2::vec_set::contains<address>(&arg1.traders, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg1.traders, arg2);
        };
    }

    public fun admin_cap_proxy_id(arg0: &AdminCap) : 0x2::object::ID {
        arg0.proxy_id
    }

    public fun balance_manager_id(arg0: &SharedBMProxy) : 0x2::object::ID {
        arg0.balance_manager_id
    }

    public fun cap_ids(arg0: &SharedBMProxy) : (0x2::object::ID, 0x2::object::ID, 0x2::object::ID) {
        (0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap>(&arg0.deposit_cap), 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap>(&arg0.trade_cap), 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap>(&arg0.withdraw_cap))
    }

    public fun cold_treasury() : address {
        @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7
    }

    public fun create_and_share(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap, arg4: vector<address>, arg5: vector<0x2::object::ID>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : AdminCap {
        let v0 = 0x2::vec_set::empty<address>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg4)) {
            let v2 = *0x1::vector::borrow<address>(&arg4, v1);
            assert!(v2 != @0x0, 1008);
            if (!0x2::vec_set::contains<address>(&v0, &v2)) {
                0x2::vec_set::insert<address>(&mut v0, v2);
            };
            v1 = v1 + 1;
        };
        let v3 = 0x2::vec_set::empty<0x2::object::ID>();
        let v4 = 0;
        while (v4 < 0x1::vector::length<0x2::object::ID>(&arg5)) {
            let v5 = *0x1::vector::borrow<0x2::object::ID>(&arg5, v4);
            if (!0x2::vec_set::contains<0x2::object::ID>(&v3, &v5)) {
                0x2::vec_set::insert<0x2::object::ID>(&mut v3, v5);
            };
            v4 = v4 + 1;
        };
        let v6 = 0x2::object::new(arg7);
        let v7 = SharedBMProxy{
            id                     : v6,
            balance_manager_id     : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg0),
            deposit_cap            : arg1,
            trade_cap              : arg2,
            withdraw_cap           : arg3,
            traders                : v0,
            allowed_pools          : v3,
            max_deep_fee_per_trade : arg6,
            paused                 : false,
        };
        0x2::transfer::share_object<SharedBMProxy>(v7);
        AdminCap{
            id       : 0x2::object::new(arg7),
            proxy_id : 0x2::object::uid_to_inner(&v6),
        }
    }

    public fun create_and_share_for_cold_treasury(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap, arg4: vector<address>, arg5: vector<0x2::object::ID>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<AdminCap>(create_and_share(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7), @0x9719ca67232b26d2e8690a0ba9b973cf64c7e51b85c1e7de09ea3926af3c82f7);
    }

    public fun execute_market_order_exact<T0, T1>(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: u64, arg6: bool, arg7: bool, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::OrderInfo) {
        assert!(!arg0.paused, 1004);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(0x2::vec_set::contains<address>(&arg0.traders, &v0), 1003);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2) == arg0.balance_manager_id, 1002);
        let v1 = 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>();
        assert!(0x1::type_name::with_defining_ids<T0>() != v1 && 0x1::type_name::with_defining_ids<T1>() != v1, 1005);
        let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_pools, &v2), 1006);
        assert!(arg5 > 0, 1009);
        let v3 = 0x2::balance::value<T0>(&arg3);
        if (arg6) {
            assert!(v3 == 0 && 0x2::balance::value<T1>(&arg4) > 0, 1010);
        } else {
            assert!(0x2::balance::value<T1>(&arg4) == 0 && v3 > 0, 1010);
        };
        let v4 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        let v5 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        let v6 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2);
        if (v3 > 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T0>(arg2, &arg0.deposit_cap, 0x2::coin::from_balance<T0>(arg3, arg10), arg10);
            0x2::balance::destroy_zero<T1>(arg4);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T1>(arg2, &arg0.deposit_cap, 0x2::coin::from_balance<T1>(arg4, arg10), arg10);
            0x2::balance::destroy_zero<T0>(arg3);
        };
        let v7 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg2, &arg0.trade_cap, arg10);
        let v8 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        let v9 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        let v10 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2);
        let v11 = if (v6 > v10) {
            v6 - v10
        } else {
            0
        };
        assert!(v11 <= arg0.max_deep_fee_per_trade, 1007);
        if (!arg7) {
            assert!(v11 == 0, 1007);
        };
        assert!(v8 >= v4, 1012);
        assert!(v9 >= v5, 1012);
        let v12 = v8 - v4;
        let v13 = v9 - v5;
        let v14 = if (arg6) {
            v12
        } else {
            v13
        };
        assert!(v14 >= arg8, 1011);
        let v15 = if (v12 > 0) {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T0>(arg2, &arg0.withdraw_cap, v12, arg10))
        } else {
            0x2::balance::zero<T0>()
        };
        let v16 = if (v13 > 0) {
            0x2::coin::into_balance<T1>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T1>(arg2, &arg0.withdraw_cap, v13, arg10))
        } else {
            0x2::balance::zero<T1>()
        };
        (v15, v16, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg1, arg2, &v7, 0, 0, arg5, arg6, arg7, arg9, arg10))
    }

    public fun is_paused(arg0: &SharedBMProxy) : bool {
        arg0.paused
    }

    public fun is_pool_allowed(arg0: &SharedBMProxy, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_pools, &arg1)
    }

    public fun is_trader(arg0: &SharedBMProxy, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.traders, &arg1)
    }

    public fun max_deep_fee_per_trade(arg0: &SharedBMProxy) : u64 {
        arg0.max_deep_fee_per_trade
    }

    public fun remove_allowed_pool(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: 0x2::object::ID) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg1.allowed_pools, &arg2)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg1.allowed_pools, &arg2);
        };
    }

    public fun remove_trader(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: address) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        if (0x2::vec_set::contains<address>(&arg1.traders, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.traders, &arg2);
        };
    }

    public fun set_max_deep_fee_per_trade(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: u64) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        arg1.max_deep_fee_per_trade = arg2;
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut SharedBMProxy, arg2: bool) {
        assert!(arg0.proxy_id == 0x2::object::id<SharedBMProxy>(arg1), 1001);
        arg1.paused = arg2;
    }

    public fun topup_deep_balance(arg0: &SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 1004);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x2::vec_set::contains<address>(&arg0.traders, &v0), 1003);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg1) == arg0.balance_manager_id, 1002);
        if (0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg2) == 0) {
            0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2);
            return
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1, &arg0.deposit_cap, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2, arg3), arg3);
    }

    // decompiled from Move bytecode v7
}

