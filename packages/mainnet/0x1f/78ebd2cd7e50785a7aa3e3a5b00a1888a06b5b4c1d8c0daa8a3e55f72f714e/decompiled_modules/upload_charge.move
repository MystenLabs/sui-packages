module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::upload_charge {
    struct PriceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct UploadPriceSet has copy, drop {
        micro_per_mib: u64,
    }

    struct UploadsPaid has copy, drop {
        scope_kind: u8,
        scope_id: 0x2::object::ID,
        purse_id: 0x2::object::ID,
        account: address,
        coin: 0x1::type_name::TypeName,
        hashes: vector<vector<u8>>,
        sizes: vector<u64>,
        costs: vector<u64>,
        total: u64,
        net_units: u64,
        price: u64,
        day: u64,
    }

    fun asker_stateless(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : (address, bool) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg4);
        if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_key(arg1, v0)) {
            assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::admits(arg0, arg1, v0, arg3), 1);
            return (v0, false)
        };
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_grant(arg2, v0) || 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_live(arg2, v0, arg3), 1);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::account_of(arg2, v0, arg3);
        assert!(v1 == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner(arg0), 1);
        (v1, true)
    }

    fun asker_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : (address, bool) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg3);
        let v0 = 0x2::tx_context::sender(arg6);
        if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_key(arg3, v0)) {
            assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::admits(arg0, arg3, v0, arg5), 1);
            return (v0, false)
        };
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_grant(arg4, v0) || 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_live(arg4, v0, arg5), 1);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::account_of(arg4, v0, arg5);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::access::is_group_writer(arg0, arg1, arg2, v1), 1);
        (v1, true)
    }

    fun assert_all_or_nothing<T0>(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: u64, arg2: u64) {
        let v0 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::coins::to_units(arg1, 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::coins::scale<T0>(arg0));
        assert!(arg2 > 0 && (arg2 as u128) + ((((v0 as u128) * (0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::platform_fee_bps(arg0) as u128) / 10000) as u64) as u128) >= (v0 as u128), 11);
    }

    fun assert_valid_period(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::last_charge_period(arg0, arg1, arg2, 1, 5, 0);
        assert!(arg3 > v0 && (arg3 as u128) <= (v0 as u128) + (1000 as u128), 12);
    }

    fun cost(arg0: u64, arg1: u64) : u64 {
        ((((arg1 as u128) * (arg0 as u128) + ((1048576 - 1) as u128)) / (1048576 as u128)) as u64)
    }

    fun execute_group_pay<T0>(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg3: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg5: u8, arg6: u64, arg7: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::TreasuryVault, arg8: address, arg9: bool, arg10: vector<vector<u8>>, arg11: vector<u64>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        assert_valid_period(arg4, 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::scope_group(), 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg3), arg6);
        let (v0, v1, v2) = validate_batch<T0>(arg0, arg2, &arg10, &arg11);
        let v3 = if (v2 > 0) {
            let v4 = if (arg9) {
                0x1::option::some<address>(arg8)
            } else {
                0x1::option::none<address>()
            };
            let v5 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::charge_group_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg1, arg2, arg3, arg4, arg5, 1, 5, v4, 0, arg6, v2, arg12, arg13);
            let v6 = 0x2::balance::value<T0>(&v5);
            assert_all_or_nothing<T0>(arg2, v2, v6);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::deposit_treasury_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg1, arg7, v5);
            v6
        } else {
            0
        };
        let v7 = UploadsPaid{
            scope_kind : arg5,
            scope_id   : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg3),
            purse_id   : 0x2::object::id<0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse>(arg4),
            account    : arg8,
            coin       : 0x1::type_name::with_defining_ids<T0>(),
            hashes     : arg10,
            sizes      : arg11,
            costs      : v1,
            total      : v2,
            net_units  : v3,
            price      : v0,
            day        : 0x2::clock::timestamp_ms(arg12) / 86400000,
        };
        0x2::event::emit_authenticated<UploadsPaid>(v7);
    }

    public fun limits() : (u64, u64, u64) {
        (16, 536870912, 100000)
    }

    public fun max_period_step() : u64 {
        1000
    }

    public(friend) entry fun pay<T0>(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg3: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg5: u8, arg6: u64, arg7: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg8: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg9: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::TreasuryVault, arg10: vector<vector<u8>>, arg11: vector<u64>, arg12: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg13: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::assert_current(arg0);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::database_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg7)) && 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::role_registry_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg8)), 7);
        let (v0, v1) = asker_with_db(arg3, arg7, arg8, arg12, arg13, arg14, arg15);
        execute_group_pay<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg9, v0, v1, arg10, arg11, arg14, arg15);
    }

    public(friend) entry fun pay_self<T0>(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg3: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg4: u64, arg5: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::TreasuryVault, arg6: vector<vector<u8>>, arg7: vector<u64>, arg8: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::assert_current(arg0);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_grant(arg8, v0) || 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_live(arg8, v0, arg9), 1);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::account_of(arg8, v0, arg9);
        assert!(0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::controller_kind(arg3) == 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::controller_account() && v1 == 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::owner(arg3), 9);
        assert_valid_period(arg3, 4, 0x2::object::id_from_address(0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::owner(arg3)), arg4);
        let (v2, v3, v4) = validate_batch<T0>(arg0, arg2, &arg6, &arg7);
        let v5 = if (v4 > 0) {
            let v6 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::charge_self_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg1, arg2, arg3, 5, 0, arg4, v4, arg9, arg10);
            let v7 = 0x2::balance::value<T0>(&v6);
            assert_all_or_nothing<T0>(arg2, v4, v7);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::deposit_treasury_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg1, arg5, v6);
            v7
        } else {
            0
        };
        let v8 = 0x2::object::id<0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse>(arg3);
        let v9 = UploadsPaid{
            scope_kind : 4,
            scope_id   : v8,
            purse_id   : v8,
            account    : v1,
            coin       : 0x1::type_name::with_defining_ids<T0>(),
            hashes     : arg6,
            sizes      : arg7,
            costs      : v3,
            total      : v4,
            net_units  : v5,
            price      : v2,
            day        : 0x2::clock::timestamp_ms(arg9) / 86400000,
        };
        0x2::event::emit_authenticated<UploadsPaid>(v9);
    }

    public(friend) entry fun pay_stateless<T0>(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg3: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg5: u8, arg6: u64, arg7: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::TreasuryVault, arg8: vector<vector<u8>>, arg9: vector<u64>, arg10: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg11: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::assert_current(arg0);
        let v0 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::database_id(arg3);
        assert!(0x1::option::is_none<0x2::object::ID>(&v0), 7);
        let (v1, v2) = asker_stateless(arg3, arg10, arg11, arg12, arg13);
        execute_group_pay<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v1, v2, arg8, arg9, arg12, arg13);
    }

    public(friend) entry fun set_upload_price(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg2: u64) {
        assert!(arg2 <= 100000, 3);
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid_mut(arg1);
        let v1 = PriceKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PriceKey>(v0, v1)) {
            let v2 = PriceKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<PriceKey, u64>(v0, v2) = arg2;
        } else {
            let v3 = PriceKey{dummy_field: false};
            0x2::dynamic_field::add<PriceKey, u64>(v0, v3, arg2);
        };
        let v4 = UploadPriceSet{micro_per_mib: arg2};
        0x2::event::emit_authenticated<UploadPriceSet>(v4);
    }

    public fun tag() : vector<u8> {
        b"reef-walrus-upload:v1"
    }

    public fun upload_price(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool) : u64 {
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::uid(arg0);
        let v1 = PriceKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PriceKey>(v0, v1)) {
            let v3 = PriceKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PriceKey, u64>(v0, v3)
        } else {
            0
        }
    }

    fun validate_batch<T0>(arg0: &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gas_pool::GasPool, arg1: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg2: &vector<vector<u8>>, arg3: &vector<u64>) : (u64, vector<u64>, u64) {
        assert!(0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::coins::is_accepted<T0>(arg1), 8);
        let v0 = 0x1::vector::length<vector<u8>>(arg2);
        let v1 = if (v0 >= 1) {
            if (v0 <= 16) {
                0x1::vector::length<u64>(arg3) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 2);
        let v2 = upload_price(arg0);
        let v3 = vector[];
        let v4 = 0;
        let v5 = 0;
        while (v5 < v0) {
            let v6 = *0x1::vector::borrow<u64>(arg3, v5);
            let v7 = if (0x1::vector::length<u8>(0x1::vector::borrow<vector<u8>>(arg2, v5)) == 32) {
                if (v6 >= 1) {
                    v6 <= 536870912
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v7, 2);
            let v8 = 0;
            while (v8 < v5) {
                assert!(*0x1::vector::borrow<vector<u8>>(arg2, v8) != *0x1::vector::borrow<vector<u8>>(arg2, v5), 2);
                v8 = v8 + 1;
            };
            let v9 = cost(v2, v6);
            0x1::vector::push_back<u64>(&mut v3, v9);
            v4 = v4 + v9;
            v5 = v5 + 1;
        };
        (v2, v3, v4)
    }

    // decompiled from Move bytecode v7
}

