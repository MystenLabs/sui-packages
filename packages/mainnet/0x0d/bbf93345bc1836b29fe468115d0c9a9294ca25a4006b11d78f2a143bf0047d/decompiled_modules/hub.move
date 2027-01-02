module 0x183835adb0047327aa46b09e0323908bffe668650d68d5c8818918717c8e4b35::hub {
    struct Hub has key {
        id: 0x2::object::UID,
        admin: address,
        operators: 0x2::vec_set::VecSet<address>,
        paused: bool,
    }

    struct SlotKey has copy, drop, store {
        pool_id: 0x2::object::ID,
    }

    struct Slot has store {
        manager_id: 0x2::object::ID,
        trade: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap,
        deposit: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap,
        withdraw: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap,
        max_deep: u64,
    }

    public fun add_operator(arg0: &mut Hub, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        if (!0x2::vec_set::contains<address>(&arg0.operators, &arg1)) {
            0x2::vec_set::insert<address>(&mut arg0.operators, arg1);
        };
    }

    fun align_limit_price(arg0: u64, arg1: u64, arg2: bool) : u64 {
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::max_price();
        if (arg1 == 0 || arg1 > v0) {
            return 0
        };
        if (arg2) {
            let v2 = if (arg0 > v0) {
                v0
            } else {
                arg0
            };
            let v3 = v2 / arg1 * arg1;
            if (v3 == 0) {
                arg1
            } else {
                v3
            }
        } else if (arg0 == 0) {
            arg1
        } else if (arg0 > v0) {
            0
        } else {
            let v4 = arg0 % arg1;
            if (v4 == 0) {
                arg0
            } else {
                let v5 = arg1 - v4;
                if (arg0 > v0 - v5) {
                    0
                } else {
                    arg0 + v5
                }
            }
        }
    }

    fun assert_admin(arg0: &Hub, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.admin, 1);
    }

    fun assert_operator(arg0: &Hub, arg1: &0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 3);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.admin || 0x2::vec_set::contains<address>(&arg0.operators, &v0), 2);
    }

    fun borrow_slot(arg0: &Hub, arg1: 0x2::object::ID, arg2: 0x2::object::ID) : &Slot {
        let v0 = SlotKey{pool_id: arg1};
        assert!(0x2::dynamic_field::exists<SlotKey>(&arg0.id, v0), 5);
        let v1 = 0x2::dynamic_field::borrow<SlotKey, Slot>(&arg0.id, v0);
        assert!(v1.manager_id == arg2, 6);
        v1
    }

    public fun create_hub(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = Hub{
            id        : 0x2::object::new(arg0),
            admin     : v0,
            operators : 0x2::vec_set::singleton<address>(v0),
            paused    : false,
        };
        0x2::transfer::share_object<Hub>(v1);
    }

    public fun create_slot<T0, T1>(arg0: &mut Hub, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_admin(arg0, arg3);
        let v0 = SlotKey{pool_id: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1)};
        assert!(!0x2::dynamic_field::exists<SlotKey>(&arg0.id, v0), 4);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::new(arg3);
        let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(&v1);
        let v3 = Slot{
            manager_id : v2,
            trade      : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_trade_cap(&mut v1, arg3),
            deposit    : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_deposit_cap(&mut v1, arg3),
            withdraw   : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_withdraw_cap(&mut v1, arg3),
            max_deep   : arg2,
        };
        0x2::dynamic_field::add<SlotKey, Slot>(&mut arg0.id, v0, v3);
        0x2::transfer::public_share_object<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(v1);
        v2
    }

    public fun flash_borrow_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg1, arg2);
        (0x2::coin::into_balance<T0>(v0), v1)
    }

    public fun flash_borrow_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg1, arg2);
        (0x2::coin::into_balance<T1>(v0), v1)
    }

    public fun has_slot(arg0: &Hub, arg1: 0x2::object::ID) : bool {
        let v0 = SlotKey{pool_id: arg1};
        0x2::dynamic_field::exists<SlotKey>(&arg0.id, v0)
    }

    fun is_deep<T0>() : bool {
        0x1::type_name::with_defining_ids<T0>() == 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>()
    }

    public fun is_operator(arg0: &Hub, arg1: address) : bool {
        arg1 == arg0.admin || 0x2::vec_set::contains<address>(&arg0.operators, &arg1)
    }

    public fun is_paused(arg0: &Hub) : bool {
        arg0.paused
    }

    public fun remove_operator(arg0: &mut Hub, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        if (0x2::vec_set::contains<address>(&arg0.operators, &arg1)) {
            0x2::vec_set::remove<address>(&mut arg0.operators, &arg1);
        };
    }

    public fun repay_settle_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: u64, arg5: address, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<T0>(&arg1) >= arg2, 8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg0, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1, arg2), arg6), arg3);
        let v0 = 0x2::balance::value<T0>(&arg1);
        assert!(v0 > 0 && v0 >= arg4, 9);
        0x2::balance::send_funds<T0>(arg1, arg5);
    }

    public fun repay_settle_base_sui_gas<T0>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0x2::sui::SUI, T0>, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: u64, arg5: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1) >= arg2, 8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<0x2::sui::SUI, T0>(arg0, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1, arg2), arg6), arg3);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0 && v0 >= arg4, 9);
        0x2::balance::join<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(arg5), arg1);
    }

    public fun repay_settle_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: u64, arg5: address, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<T1>(&arg1) >= arg2, 8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg0, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg1, arg2), arg6), arg3);
        let v0 = 0x2::balance::value<T1>(&arg1);
        assert!(v0 > 0 && v0 >= arg4, 9);
        0x2::balance::send_funds<T1>(arg1, arg5);
    }

    public fun repay_settle_quote_sui_gas<T0>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, 0x2::sui::SUI>, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: u64, arg5: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1) >= arg2, 8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, 0x2::sui::SUI>(arg0, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1, arg2), arg6), arg3);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0 && v0 >= arg4, 9);
        0x2::balance::join<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(arg5), arg1);
    }

    public fun set_paused(arg0: &mut Hub, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg2);
        arg0.paused = arg1;
    }

    public fun slot_manager_id(arg0: &Hub, arg1: 0x2::object::ID) : 0x2::object::ID {
        let v0 = SlotKey{pool_id: arg1};
        assert!(0x2::dynamic_field::exists<SlotKey>(&arg0.id, v0), 5);
        0x2::dynamic_field::borrow<SlotKey, Slot>(&arg0.id, v0).manager_id
    }

    public fun stake_slot<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_operator(arg0, arg4);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg2, &borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2)).trade, arg4);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::stake<T0, T1>(arg1, arg2, &v0, arg3, arg4);
    }

    public fun swap_ab_deep_a2b<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0 && arg3 == 0) {
            return (0x2::balance::zero<T1>(), arg1)
        };
        let v0 = if (!0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg0) && 0x2::funds_accumulator::withdrawal_limit<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(&arg2) > 0) {
            0x2::coin::redeem_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2, arg6)
        } else {
            0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg6)
        };
        let (v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg6), v0, arg3, arg5, arg6);
        let v4 = v3;
        if (0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v4) == 0) {
            0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4);
        } else {
            0x2::balance::send_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4), arg4);
        };
        (0x2::coin::into_balance<T1>(v2), 0x2::coin::into_balance<T0>(v1))
    }

    public fun swap_ab_deep_a2b_implicit<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        swap_ab_deep_a2b<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x2::clock::borrow(), arg5)
    }

    public fun swap_ab_deep_b2a<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg1) == 0 && arg3 == 0) {
            return (0x2::balance::zero<T0>(), arg1)
        };
        let v0 = if (!0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg0) && 0x2::funds_accumulator::withdrawal_limit<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(&arg2) > 0) {
            0x2::coin::redeem_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2, arg6)
        } else {
            0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg6)
        };
        let (v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg1, arg6), v0, arg3, arg5, arg6);
        let v4 = v3;
        if (0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v4) == 0) {
            0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4);
        } else {
            0x2::balance::send_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4), arg4);
        };
        (0x2::coin::into_balance<T0>(v1), 0x2::coin::into_balance<T1>(v2))
    }

    public fun swap_ab_deep_b2a_implicit<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        swap_ab_deep_b2a<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x2::clock::borrow(), arg5)
    }

    public fun swap_hub_a2b<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        assert_operator(arg0, arg6);
        let v0 = borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2));
        let v1 = 0x2::balance::value<T0>(&arg3);
        if (v1 == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let (v2, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        if (v3 == 0 || v2 == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let v5 = align_limit_price(arg4, v2, false);
        if (v5 == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let (v6, v7) = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg1)) {
            (false, v1 / v3 * v3)
        } else {
            let v8 = if (is_deep<T0>() || is_deep<T1>()) {
                0
            } else {
                0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2)
            };
            if (v8 > 0) {
                let (v9, _, v11) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v1, arg5);
                if (v8 >= v11) {
                    (true, (v1 - v9) / v3 * v3)
                } else {
                    let (v12, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg1);
                    let v15 = (((v1 as u128) * 1000000000 / (1000000000 + ((v12 as u128) * 5 + 3) / 4)) as u64);
                    let (v16, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, v1, arg5);
                    let v19 = v1 - v16;
                    let v20 = if (v15 < v19) {
                        v15
                    } else {
                        v19
                    };
                    (false, v20 / v3 * v3)
                }
            } else {
                let (v21, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg1);
                let v24 = (((v1 as u128) * 1000000000 / (1000000000 + ((v21 as u128) * 5 + 3) / 4)) as u64);
                let (v25, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, v1, arg5);
                let v28 = v1 - v25;
                let v29 = if (v24 < v28) {
                    v24
                } else {
                    v28
                };
                (false, v29 / v3 * v3)
            }
        };
        if (v7 < v4) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let v30 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        let v31 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T0>(arg2, &v0.deposit, 0x2::coin::from_balance<T0>(arg3, arg6), arg6);
        let v32 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg2, &v0.trade, arg6);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_limit_order<T0, T1>(arg1, arg2, &v32, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::immediate_or_cancel(), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), v5, v7, false, v6, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::max_u64(), arg5, arg6);
        let v33 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        let v34 = if (v33 > v31) {
            v33 - v31
        } else {
            0
        };
        let v35 = if (v34 > 0) {
            0x2::coin::into_balance<T1>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T1>(arg2, &v0.withdraw, v34, arg6))
        } else {
            0x2::balance::zero<T1>()
        };
        let v36 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        let v37 = if (v36 > v30) {
            v36 - v30
        } else {
            0
        };
        let v38 = if (v37 > 0) {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T0>(arg2, &v0.withdraw, v37, arg6))
        } else {
            0x2::balance::zero<T0>()
        };
        (v35, v38)
    }

    public fun swap_hub_a2b_implicit<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        swap_hub_a2b<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x2::clock::borrow(), arg5)
    }

    public fun swap_hub_b2a<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert_operator(arg0, arg6);
        let v0 = borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2));
        let v1 = 0x2::balance::value<T1>(&arg3);
        if (v1 == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let (v2, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        if (v3 == 0 || v2 == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let v5 = align_limit_price(arg4, v2, true);
        if (v5 == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let (v6, v7) = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg1)) {
            let (v8, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v1, arg5);
            (false, v8 / v3 * v3)
        } else {
            let v11 = if (is_deep<T0>() || is_deep<T1>()) {
                0
            } else {
                0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2)
            };
            if (v11 > 0) {
                let (v12, _, v14) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v1, arg5);
                if (v11 >= v14) {
                    (true, v12 / v3 * v3)
                } else {
                    let (v15, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, v1, arg5);
                    (false, v15 / v3 * v3)
                }
            } else {
                let (v18, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, v1, arg5);
                (false, v18 / v3 * v3)
            }
        };
        if (v7 < v4) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let v21 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        let v22 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T1>(arg2, &v0.deposit, 0x2::coin::from_balance<T1>(arg3, arg6), arg6);
        let v23 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg2, &v0.trade, arg6);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_limit_order<T0, T1>(arg1, arg2, &v23, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::immediate_or_cancel(), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), v5, v7, true, v6, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::max_u64(), arg5, arg6);
        let v24 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg2);
        let v25 = if (v24 > v22) {
            v24 - v22
        } else {
            0
        };
        let v26 = if (v25 > 0) {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T0>(arg2, &v0.withdraw, v25, arg6))
        } else {
            0x2::balance::zero<T0>()
        };
        let v27 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg2);
        let v28 = if (v27 > v21) {
            v27 - v21
        } else {
            0
        };
        let v29 = if (v28 > 0) {
            0x2::coin::into_balance<T1>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T1>(arg2, &v0.withdraw, v28, arg6))
        } else {
            0x2::balance::zero<T1>()
        };
        (v26, v29)
    }

    public fun swap_hub_b2a_implicit<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        swap_hub_b2a<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x2::clock::borrow(), arg5)
    }

    public fun topup_deep<T0, T1>(arg0: &Hub, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg4: &mut 0x2::tx_context::TxContext) {
        assert_operator(arg0, arg4);
        let v0 = borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2));
        let v1 = 0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg3);
        if (v1 == 0) {
            0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3);
            return
        };
        if (v0.max_deep > 0) {
            assert!((0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2) as u128) + (v1 as u128) <= (v0.max_deep as u128), 7);
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2, &v0.deposit, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3, arg4), arg4);
    }

    public fun unstake_slot<T0, T1>(arg0: &Hub, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0x2::tx_context::TxContext) {
        assert_admin(arg0, arg3);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(arg2, &borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2)).trade, arg3);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::unstake<T0, T1>(arg1, arg2, &v0, arg3);
    }

    public fun withdraw_asset<T0, T1, T2>(arg0: &Hub, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        assert_admin(arg0, arg4);
        0x2::coin::into_balance<T2>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T2>(arg2, &borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2)).withdraw, arg3, arg4))
    }

    public fun withdraw_deep<T0, T1>(arg0: &Hub, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP> {
        assert_admin(arg0, arg4);
        0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg2, &borrow_slot(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::id<T0, T1>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::id(arg2)).withdraw, arg3, arg4))
    }

    // decompiled from Move bytecode v7
}

