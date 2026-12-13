module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_charge {
    struct SafetyKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Day has copy, drop, store {
        day: u64,
        spent: u64,
    }

    struct Safety has store {
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        daily_mist: u64,
        calls_per_account: u64,
        today: Day,
        calls: 0x2::table::Table<address, Day>,
        periods: 0x2::table::Table<u64, u64>,
    }

    struct SafetySet has copy, drop {
        daily_mist: u64,
        calls_per_account: u64,
    }

    struct SafetyDeposited has copy, drop {
        from: address,
        amount: u64,
    }

    struct SafetyWithdrawn has copy, drop {
        amount: u64,
        to: address,
    }

    struct SettlementPlaced has copy, drop {
        slot: u64,
        period: u64,
        coin: 0x1::type_name::TypeName,
        station: address,
        gas: u64,
        fee: u64,
        sui_left: u64,
    }

    struct SafetySettled has copy, drop {
        slot: u64,
        period: u64,
        accounts: vector<address>,
        gas: vector<u64>,
        paid: u64,
        digests_hash: vector<u8>,
    }

    public(friend) entry fun acquire_agent(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg6: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : u64 {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::acquire_agent_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, arg6, live_sender(arg0, arg1, arg2, arg8, arg9), arg7, arg8, arg9)
    }

    public(friend) entry fun acquire_group(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg6: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg7: u8, arg8: u8, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : u64 {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::acquire_group_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, arg6, arg7, arg8, arg9, live_sender(arg0, arg1, arg2, arg11, arg12), arg10, arg11, arg12)
    }

    public(friend) entry fun acquire_self(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::acquire_self_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, live_sender(arg0, arg1, arg2, arg7, arg8), arg6, arg7, arg8)
    }

    fun assert_gas_coin<T0>() {
        assert!(0x1::type_name::with_defining_ids<T0>() == 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 13);
    }

    fun dead(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64) : bool {
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::dir(arg0);
        if (arg2 >= 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_count(v0)) {
            return true
        };
        let v1 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot(v0, arg2);
        if (0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_retired(&v1) || 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_banned(&v1)) {
            return true
        };
        let v2 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_operator(&v1);
        if (!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_operator(arg1, v2)) {
            true
        } else {
            let v4 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg1, v2);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_banned(&v4)
        }
    }

    public(friend) entry fun deposit_safety(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = safety_mut(arg0, arg2);
        0x2::balance::join<0x2::sui::SUI>(&mut v0.funds, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = SafetyDeposited{
            from   : 0x2::tx_context::sender(arg2),
            amount : 0x2::coin::value<0x2::sui::SUI>(&arg1),
        };
        0x2::event::emit<SafetyDeposited>(v1);
    }

    fun has_safety(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : bool {
        let v0 = SafetyKey{dummy_field: false};
        0x2::dynamic_field::exists<SafetyKey>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid(arg0), v0)
    }

    public fun is_dead(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64) : bool {
        dead(arg0, arg1, arg2)
    }

    public(friend) fun live_sender(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg2);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::assert_current(arg0);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::assert_current(arg1);
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::live_slot(arg1, arg2, 0x2::tx_context::sender(arg4), arg3);
        assert!(0x1::option::is_some<u64>(&v0), 1);
        0x1::option::destroy_some<u64>(v0)
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun place<T0>(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: u64, arg2: u64, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x2::balance::value<T0>(&arg3);
        let v2 = 0x2::balance::value<0x2::sui::SUI>(&arg5);
        let v3 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid_mut(arg0);
        if (v1 > 0) {
            if (v0 == 0x1::type_name::with_defining_ids<0x2::sui::SUI>()) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg3, arg6), 0x2::tx_context::sender(arg6));
            } else {
                0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::credit<T0>(v3, arg1, arg3);
            };
        } else {
            0x2::balance::destroy_zero<T0>(arg3);
        };
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::credit<T0>(v3, arg1, arg4);
        if (v2 > 0) {
            0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::add_funds(arg0, arg5);
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(arg5);
        };
        let v4 = SettlementPlaced{
            slot     : arg1,
            period   : arg2,
            coin     : v0,
            station  : 0x2::tx_context::sender(arg6),
            gas      : v1,
            fee      : 0x2::balance::value<T0>(&arg4),
            sui_left : v2,
        };
        0x2::event::emit_authenticated<SettlementPlaced>(v4);
    }

    public(friend) entry fun reclaim(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg6: u8, arg7: 0x2::object::ID, arg8: u8, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg2);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::assert_current(arg0);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::assert_current(arg1);
        assert!(dead(arg1, arg2, arg9), 3);
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::release_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
    }

    fun safety(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : &Safety {
        let v0 = SafetyKey{dummy_field: false};
        0x2::dynamic_field::borrow<SafetyKey, Safety>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid(arg0), v0)
    }

    public fun safety_calls_per_account(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : u64 {
        if (has_safety(arg0)) {
            safety(arg0).calls_per_account
        } else {
            0
        }
    }

    public fun safety_calls_today(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: address, arg2: &0x2::clock::Clock) : u64 {
        if (!has_safety(arg0) || !0x2::table::contains<address, Day>(&safety(arg0).calls, arg1)) {
            return 0
        };
        let v0 = *0x2::table::borrow<address, Day>(&safety(arg0).calls, arg1);
        if (v0.day == 0x2::clock::timestamp_ms(arg2) / 86400000) {
            v0.spent
        } else {
            0
        }
    }

    public fun safety_daily_mist(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : u64 {
        if (has_safety(arg0)) {
            safety(arg0).daily_mist
        } else {
            0
        }
    }

    public fun safety_funds(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : u64 {
        if (has_safety(arg0)) {
            0x2::balance::value<0x2::sui::SUI>(&safety(arg0).funds)
        } else {
            0
        }
    }

    public fun safety_last_period(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: u64) : u64 {
        if (has_safety(arg0) && 0x2::table::contains<u64, u64>(&safety(arg0).periods, arg1)) {
            *0x2::table::borrow<u64, u64>(&safety(arg0).periods, arg1)
        } else {
            0
        }
    }

    fun safety_mut(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &mut 0x2::tx_context::TxContext) : &mut Safety {
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid_mut(arg0);
        let v1 = SafetyKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<SafetyKey>(v0, v1)) {
            let v2 = SafetyKey{dummy_field: false};
            let v3 = Day{
                day   : 0,
                spent : 0,
            };
            let v4 = Safety{
                funds             : 0x2::balance::zero<0x2::sui::SUI>(),
                daily_mist        : 0,
                calls_per_account : 0,
                today             : v3,
                calls             : 0x2::table::new<address, Day>(arg1),
                periods           : 0x2::table::new<u64, u64>(arg1),
            };
            0x2::dynamic_field::add<SafetyKey, Safety>(v0, v2, v4);
        };
        let v5 = SafetyKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<SafetyKey, Safety>(v0, v5)
    }

    public fun safety_spent_today(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x2::clock::Clock) : u64 {
        if (!has_safety(arg0)) {
            return 0
        };
        let v0 = safety(arg0).today;
        if (v0.day == 0x2::clock::timestamp_ms(arg1) / 86400000) {
            v0.spent
        } else {
            0
        }
    }

    public(friend) entry fun set_safety(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 <= 10000000000 && arg3 <= 20, 5);
        let v0 = safety_mut(arg1, arg4);
        v0.daily_mist = arg2;
        v0.calls_per_account = arg3;
        let v1 = SafetySet{
            daily_mist        : arg2,
            calls_per_account : arg3,
        };
        0x2::event::emit_authenticated<SafetySet>(v1);
    }

    public(friend) entry fun settle_agent<T0>(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg6: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: u64, arg14: 0x2::coin::Coin<0x2::sui::SUI>, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        let v0 = live_sender(arg0, arg1, arg2, arg15, arg16);
        assert_gas_coin<T0>();
        let (v1, v2, v3) = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::settle_agent_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, arg6, v0, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16);
        place<T0>(arg0, v0, arg7, v1, v2, v3, arg16);
    }

    public(friend) entry fun settle_group<T0>(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg6: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg7: u8, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: vector<u8>, arg14: vector<address>, arg15: vector<u64>, arg16: u64, arg17: 0x2::coin::Coin<0x2::sui::SUI>, arg18: &0x2::clock::Clock, arg19: &mut 0x2::tx_context::TxContext) {
        let v0 = live_sender(arg0, arg1, arg2, arg18, arg19);
        assert_gas_coin<T0>();
        let (v1, v2, v3) = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::settle_group_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, arg6, arg7, v0, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19);
        place<T0>(arg0, v0, arg8, v1, v2, v3, arg19);
    }

    public(friend) entry fun settle_safety(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: u64, arg4: vector<address>, arg5: vector<u64>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = live_sender(arg0, arg1, arg2, arg7, arg8);
        assert!(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::is_listed(arg0, v0), 12);
        let v1 = 0x1::vector::length<address>(&arg4);
        let v2 = if (v1 > 0) {
            if (v1 <= 64) {
                if (v1 == 0x1::vector::length<u64>(&arg5)) {
                    0x1::vector::length<u8>(&arg6) == 32
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 4);
        let v3 = 0x2::clock::timestamp_ms(arg7) / 86400000;
        let v4 = safety_mut(arg0, arg8);
        let v5 = if (0x2::table::contains<u64, u64>(&v4.periods, v0)) {
            *0x2::table::borrow<u64, u64>(&v4.periods, v0)
        } else {
            0
        };
        assert!(v5 < 18446744073709551615 && arg3 == v5 + 1, 6);
        if (0x2::table::contains<u64, u64>(&v4.periods, v0)) {
            *0x2::table::borrow_mut<u64, u64>(&mut v4.periods, v0) = arg3;
        } else {
            0x2::table::add<u64, u64>(&mut v4.periods, v0, arg3);
        };
        let v6 = 0;
        let v7 = 0;
        while (v7 < v1) {
            let v8 = *0x1::vector::borrow<u64>(&arg5, v7);
            assert!(v8 > 0 && v8 <= 50000000, 4);
            v6 = v6 + v8;
            v7 = v7 + 1;
        };
        if (v4.today.day != v3) {
            let v9 = Day{
                day   : v3,
                spent : 0,
            };
            v4.today = v9;
        };
        let v10 = if (v4.today.spent >= v4.daily_mist) {
            0
        } else {
            v4.daily_mist - v4.today.spent
        };
        let v11 = min(v6, min(v10, 0x2::balance::value<0x2::sui::SUI>(&v4.funds)));
        assert!(v11 > 0, 8);
        let v12 = 0;
        v7 = 0;
        while (v7 < v1 && v12 < v11) {
            let v13 = *0x1::vector::borrow<address>(&arg4, v7);
            let v14 = if (0x2::table::contains<address, Day>(&v4.calls, v13)) {
                if (0x2::table::borrow<address, Day>(&v4.calls, v13).day == v3) {
                    0x2::table::borrow<address, Day>(&v4.calls, v13).spent
                } else {
                    0
                }
            } else {
                0
            };
            assert!(v14 < v4.calls_per_account, 7);
            let v15 = Day{
                day   : v3,
                spent : v14 + 1,
            };
            if (0x2::table::contains<address, Day>(&v4.calls, v13)) {
                *0x2::table::borrow_mut<address, Day>(&mut v4.calls, v13) = v15;
            } else {
                0x2::table::add<address, Day>(&mut v4.calls, v13, v15);
            };
            v12 = v12 + *0x1::vector::borrow<u64>(&arg5, v7);
            v7 = v7 + 1;
        };
        v4.today.spent = v4.today.spent + v11;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut v4.funds, v11), arg8), 0x2::tx_context::sender(arg8));
        let v16 = SafetySettled{
            slot         : v0,
            period       : arg3,
            accounts     : arg4,
            gas          : arg5,
            paid         : v11,
            digests_hash : arg6,
        };
        0x2::event::emit_authenticated<SafetySettled>(v16);
    }

    public(friend) entry fun settle_self<T0>(arg0: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station::Stations, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg4: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg5: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: u64, arg13: 0x2::coin::Coin<0x2::sui::SUI>, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        let v0 = live_sender(arg0, arg1, arg2, arg14, arg15);
        assert_gas_coin<T0>();
        let (v1, v2, v3) = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::holds::settle_self_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg3, arg4, arg5, v0, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        place<T0>(arg0, v0, arg6, v1, v2, v3, arg15);
    }

    public(friend) entry fun withdraw_safety(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 != @0x0, 11);
        let v0 = safety_mut(arg1, arg4);
        assert!(0x2::balance::value<0x2::sui::SUI>(&v0.funds) >= arg2, 9);
        let v1 = SafetyWithdrawn{
            amount : arg2,
            to     : arg3,
        };
        0x2::event::emit_authenticated<SafetyWithdrawn>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut v0.funds, arg2), arg4), arg3);
    }

    // decompiled from Move bytecode v7
}

