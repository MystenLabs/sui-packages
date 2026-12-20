module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::upload_charge {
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

    fun asker_stateless(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : (address, bool) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg4);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::has_key(arg1, v0)) {
            assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg0, arg1, v0, arg3), 1);
            return (v0, false)
        };
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg2, v0) || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg2, v0, arg3), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg2, v0, arg3);
        assert!(v1 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg0), 1);
        (v1, true)
    }

    fun asker_with_db(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : (address, bool) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg3);
        let v0 = 0x2::tx_context::sender(arg6);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::has_key(arg3, v0)) {
            assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg0, arg3, v0, arg5), 1);
            return (v0, false)
        };
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg4, v0) || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg4, v0, arg5), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg4, v0, arg5);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::is_group_writer(arg0, arg1, arg2, v1), 1);
        (v1, true)
    }

    fun assert_all_or_nothing<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: u64, arg2: u64) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(arg1, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0));
        assert!(arg2 > 0 && (arg2 as u128) + ((((v0 as u128) * (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::platform_fee_bps(arg0) as u128) / 10000) as u64) as u128) >= (v0 as u128), 11);
    }

    fun assert_valid_period(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::last_charge_period(arg0, arg1, arg2, 1, 5, 0);
        assert!(arg3 > v0 && (arg3 as u128) <= (v0 as u128) + (1000 as u128), 12);
    }

    fun cost(arg0: u64, arg1: u64) : u64 {
        ((((arg1 as u128) * (arg0 as u128) + ((1048576 - 1) as u128)) / (1048576 as u128)) as u64)
    }

    fun execute_group_pay<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault, arg8: address, arg9: bool, arg10: vector<vector<u8>>, arg11: vector<u64>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        assert_valid_period(arg4, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::scope_group(), 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3), arg6);
        let (v0, v1, v2) = validate_batch<T0>(arg0, arg2, &arg10, &arg11);
        let v3 = if (v2 > 0) {
            let v4 = if (arg9) {
                0x1::option::some<address>(arg8)
            } else {
                0x1::option::none<address>()
            };
            let (v5, v6) = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::charge_group_for_v2<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness, T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg2, arg3, arg4, arg5, 1, 5, v4, 0, arg6, v2, arg12, arg13);
            let v7 = v5;
            let v8 = 0x2::balance::value<T0>(&v7);
            assert_all_or_nothing<T0>(arg2, v2, v8);
            0x2::balance::join<T0>(&mut v7, v6);
            0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::deposit_treasury_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness, T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg7, v7);
            v8
        } else {
            0
        };
        let v9 = UploadsPaid{
            scope_kind : arg5,
            scope_id   : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3),
            purse_id   : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4),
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
        0x2::event::emit_authenticated<UploadsPaid>(v9);
    }

    public fun limits() : (u64, u64, u64) {
        (16, 536870912, 100000)
    }

    public fun max_period_step() : u64 {
        1000
    }

    public(friend) entry fun pay<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg8: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg9: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault, arg10: vector<vector<u8>>, arg11: vector<u64>, arg12: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg13: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg7)) && 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::role_registry_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg8)), 7);
        let (v0, v1) = asker_with_db(arg3, arg7, arg8, arg12, arg13, arg14, arg15);
        execute_group_pay<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg9, v0, v1, arg10, arg11, arg14, arg15);
    }

    public(friend) entry fun pay_self<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u64, arg5: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault, arg6: vector<vector<u8>>, arg7: vector<u64>, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg8, v0) || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg8, v0, arg9), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg8, v0, arg9);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg3) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_account() && v1 == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::owner(arg3), 9);
        assert_valid_period(arg3, 4, 0x2::object::id_from_address(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::owner(arg3)), arg4);
        let (v2, v3, v4) = validate_batch<T0>(arg0, arg2, &arg6, &arg7);
        let v5 = if (v4 > 0) {
            let (v6, v7) = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::charge_self_for_v2<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness, T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg2, arg3, 5, 0, arg4, v4, arg9, arg10);
            let v8 = v6;
            let v9 = 0x2::balance::value<T0>(&v8);
            assert_all_or_nothing<T0>(arg2, v4, v9);
            0x2::balance::join<T0>(&mut v8, v7);
            0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::deposit_treasury_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness, T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg5, v8);
            v9
        } else {
            0
        };
        let v10 = 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3);
        let v11 = UploadsPaid{
            scope_kind : 4,
            scope_id   : v10,
            purse_id   : v10,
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
        0x2::event::emit_authenticated<UploadsPaid>(v11);
    }

    public(friend) entry fun pay_stateless<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault, arg8: vector<vector<u8>>, arg9: vector<u64>, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg11: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg3);
        assert!(0x1::option::is_none<0x2::object::ID>(&v0), 7);
        let (v1, v2) = asker_stateless(arg3, arg10, arg11, arg12, arg13);
        execute_group_pay<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v1, v2, arg8, arg9, arg12, arg13);
    }

    public(friend) entry fun set_upload_price(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64) {
        assert!(arg2 <= 100000, 3);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg1);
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

    public fun upload_price(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = PriceKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PriceKey>(v0, v1)) {
            let v3 = PriceKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PriceKey, u64>(v0, v3)
        } else {
            0
        }
    }

    fun validate_batch<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &vector<vector<u8>>, arg3: &vector<u64>) : (u64, vector<u64>, u64) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::is_accepted<T0>(arg1), 8);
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

