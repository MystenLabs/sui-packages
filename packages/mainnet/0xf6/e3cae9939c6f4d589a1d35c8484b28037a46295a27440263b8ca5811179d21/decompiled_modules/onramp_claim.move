module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::onramp_claim {
    struct OnrampClaimed has copy, drop {
        controller_kind: u8,
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        claimed: u64,
        remainder: u64,
        source: u8,
        by: address,
    }

    struct OnrampRescued has copy, drop {
        controller_kind: u8,
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
        source: u8,
        by: address,
    }

    fun assert_account_owner(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: address) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg0) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_account(), 6);
        assert!(arg1 == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::owner(arg0), 4);
    }

    fun assert_agent_owner(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg2: address) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg0) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_agent() && 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg0) == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg1), 6);
        assert!(arg2 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::account(arg1), 4);
    }

    fun assert_app_owner(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: address) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg0) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_app() && 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg0) == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg1), 6);
        assert!(arg2 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg1), 4);
    }

    fun assert_group_admin_db(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: address) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg0) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_group() && 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg0) == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1), 6);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2)) && 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::role_registry_id(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg3)), 7);
        assert!(arg4 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg1), 5);
    }

    fun assert_group_admin_stateless(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: address) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg0) == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_group() && 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg0) == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1), 6);
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg1);
        assert!(0x1::option::is_none<0x2::object::ID>(&v0), 7);
        assert!(arg2 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg1), 5);
    }

    fun assert_rescue_destination(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: address, arg2: address) {
        let v0 = if (arg1 != @0x0) {
            if (arg1 != arg2) {
                if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg0, arg1)) {
                    !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg0, arg1)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 8);
    }

    fun assert_self_signed(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg0, v0), 9);
        v0
    }

    public(friend) entry fun claim_purse_funds<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: &0x2::accumulator::AccumulatorRoot, arg5: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::is_accepted<T0>(arg1), 2);
        let v0 = 0x2::balance::settled_funds_value<T0>(arg4, 0x2::object::id_address<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3));
        assert!(v0 > 0, 1);
        let v1 = remaining_cap_units(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::deposit_cap(arg1), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::funds<T0>(arg3), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg1));
        assert!(v1 > 0, 3);
        let v2 = min(v0, v1);
        let v3 = 0x2::tx_context::sender(arg5);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::deposit_balance_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg1, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg3, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::withdraw_object_funds_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg1, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg3, v2), v3);
        let v4 = OnrampClaimed{
            controller_kind : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg3),
            purse_id        : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3),
            coin            : 0x1::type_name::with_defining_ids<T0>(),
            claimed         : v2,
            remainder       : v0 - v2,
            source          : 2,
            by              : v3,
        };
        0x2::event::emit<OnrampClaimed>(v4);
    }

    public(friend) entry fun claim_purse_received<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg5: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::is_accepted<T0>(arg1), 2);
        let v0 = remaining_cap_units(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::deposit_cap(arg1), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::funds<T0>(arg3), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg1));
        assert!(v0 > 0, 3);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::receive_coin_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg1, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg3, arg4);
        let v2 = 0x2::coin::value<T0>(&v1);
        assert!(v2 > 0, 1);
        let v3 = 0x2::tx_context::sender(arg5);
        let (v4, v5) = if (v2 <= v0) {
            0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::deposit_balance_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg1, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg3, 0x2::coin::into_balance<T0>(v1), v3);
            (v2, 0)
        } else {
            0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::deposit_balance_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg1, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg3, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut v1, v0, arg5)), v3);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v1, 0x2::object::id_address<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3));
            (v0, v2 - v0)
        };
        let v6 = OnrampClaimed{
            controller_kind : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg3),
            purse_id        : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3),
            coin            : 0x1::type_name::with_defining_ids<T0>(),
            claimed         : v4,
            remainder       : v5,
            source          : 1,
            by              : v3,
        };
        0x2::event::emit<OnrampClaimed>(v6);
    }

    fun finish_rescue_funds<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg3: u64, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: address, arg7: &mut 0x2::tx_context::TxContext) {
        assert_rescue_destination(arg5, arg4, 0x2::object::id_address<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2));
        assert!(arg3 > 0, 1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::withdraw_object_funds_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg2, arg3), arg7), arg4);
        let v0 = OnrampRescued{
            controller_kind : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg2),
            purse_id        : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2),
            coin            : 0x1::type_name::with_defining_ids<T0>(),
            amount          : arg3,
            to              : arg4,
            source          : 2,
            by              : arg6,
        };
        0x2::event::emit_authenticated<OnrampRescued>(v0);
    }

    fun finish_rescue_received<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg3: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: address) {
        assert_rescue_destination(arg5, arg4, 0x2::object::id_address<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2));
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::receive_coin_for<T0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(arg0, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg2, arg3);
        let v1 = 0x2::coin::value<T0>(&v0);
        assert!(v1 > 0, 1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v0, arg4);
        let v2 = OnrampRescued{
            controller_kind : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_kind(arg2),
            purse_id        : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2),
            coin            : 0x1::type_name::with_defining_ids<T0>(),
            amount          : v1,
            to              : arg4,
            source          : 1,
            by              : arg6,
        };
        0x2::event::emit_authenticated<OnrampRescued>(v2);
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun remaining_cap_units(arg0: 0x1::option::Option<u64>, arg1: u64, arg2: u64) : u64 {
        let v0 = if (0x1::option::is_none<u64>(&arg0)) {
            18446744073709551615
        } else {
            let v1 = (*0x1::option::borrow<u64>(&arg0) as u128) * (arg2 as u128);
            if (v1 < 18446744073709551615) {
                v1
            } else {
                18446744073709551615
            }
        };
        let v2 = (arg1 as u128);
        if (v2 >= v0) {
            0
        } else {
            ((v0 - v2) as u64)
        }
    }

    public(friend) entry fun rescue_account_purse_funds_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: &0x2::accumulator::AccumulatorRoot, arg5: u64, arg6: address, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg7, arg8);
        assert_account_owner(arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg3, arg5, arg6, arg7, v0, arg8);
    }

    public(friend) entry fun rescue_account_purse_funds_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: &0x2::accumulator::AccumulatorRoot, arg5: u64, arg6: address, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg13, 20, rescue_funds_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3), arg5, arg6), arg7, arg8, arg9, arg10, arg11, arg12, arg14, arg15);
        assert_account_owner(arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg3, arg5, arg6, arg13, v0, arg15);
    }

    public(friend) entry fun rescue_account_purse_received_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg6, arg7);
        assert_account_owner(arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg3, arg4, arg5, arg6, v0);
    }

    public(friend) entry fun rescue_account_purse_received_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg5: address, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg12, 20, rescue_received_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3), 0x2::transfer::receiving_object_id<0x2::coin::Coin<T0>>(&arg4), arg5), arg6, arg7, arg8, arg9, arg10, arg11, arg13, arg14);
        assert_account_owner(arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg3, arg4, arg5, arg12, v0);
    }

    public(friend) entry fun rescue_agent_purse_funds_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg8, arg9);
        assert_agent_owner(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg8, v0, arg9);
    }

    public(friend) entry fun rescue_agent_purse_funds_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg14, 20, rescue_funds_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), arg6, arg7), arg8, arg9, arg10, arg11, arg12, arg13, arg15, arg16);
        assert_agent_owner(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg14, v0, arg16);
    }

    public(friend) entry fun rescue_agent_purse_received_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg7, arg8);
        assert_agent_owner(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg7, v0);
    }

    public(friend) entry fun rescue_agent_purse_received_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg13, 20, rescue_received_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), 0x2::transfer::receiving_object_id<0x2::coin::Coin<T0>>(&arg5), arg6), arg7, arg8, arg9, arg10, arg11, arg12, arg14, arg15);
        assert_agent_owner(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg13, v0);
    }

    public(friend) entry fun rescue_app_purse_funds_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg8, arg9);
        assert_app_owner(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg8, v0, arg9);
    }

    public(friend) entry fun rescue_app_purse_funds_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg14, 20, rescue_funds_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), arg6, arg7), arg8, arg9, arg10, arg11, arg12, arg13, arg15, arg16);
        assert_app_owner(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg14, v0, arg16);
    }

    public(friend) entry fun rescue_app_purse_received_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg7, arg8);
        assert_app_owner(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg7, v0);
    }

    public(friend) entry fun rescue_app_purse_received_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg13, 20, rescue_received_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), 0x2::transfer::receiving_object_id<0x2::coin::Coin<T0>>(&arg5), arg6), arg7, arg8, arg9, arg10, arg11, arg12, arg14, arg15);
        assert_app_owner(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg13, v0);
    }

    fun rescue_funds_payload<T0>(arg0: 0x2::object::ID, arg1: u64, arg2: address) : vector<u8> {
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::push_back<u8>(&mut v0, 2);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::type_name::TypeName>(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        v0
    }

    public(friend) entry fun rescue_group_purse_funds_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg7: &0x2::accumulator::AccumulatorRoot, arg8: u64, arg9: address, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg10, arg11);
        assert_group_admin_db(arg6, arg3, arg4, arg5, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg6, arg8, arg9, arg10, v0, arg11);
    }

    public(friend) entry fun rescue_group_purse_funds_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg7: &0x2::accumulator::AccumulatorRoot, arg8: u64, arg9: address, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: vector<u8>, arg16: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg17: &0x2::clock::Clock, arg18: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg16, 21, rescue_funds_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg6), arg8, arg9), arg10, arg11, arg12, arg13, arg14, arg15, arg17, arg18);
        assert_group_admin_db(arg6, arg3, arg4, arg5, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg6, arg8, arg9, arg16, v0, arg18);
    }

    public(friend) entry fun rescue_group_purse_received_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg7: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg8: address, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg9, arg10);
        assert_group_admin_db(arg6, arg3, arg4, arg5, v0);
        finish_rescue_received<T0>(arg1, arg2, arg6, arg7, arg8, arg9, v0);
    }

    public(friend) entry fun rescue_group_purse_received_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg7: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg8: address, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg15, 21, rescue_received_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg6), 0x2::transfer::receiving_object_id<0x2::coin::Coin<T0>>(&arg7), arg8), arg9, arg10, arg11, arg12, arg13, arg14, arg16, arg17);
        assert_group_admin_db(arg6, arg3, arg4, arg5, v0);
        finish_rescue_received<T0>(arg1, arg2, arg6, arg7, arg8, arg15, v0);
    }

    fun rescue_received_payload<T0>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: address) : vector<u8> {
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::push_back<u8>(&mut v0, 1);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::type_name::TypeName>(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        v0
    }

    public(friend) entry fun rescue_stateless_group_purse_funds_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg8, arg9);
        assert_group_admin_stateless(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg8, v0, arg9);
    }

    public(friend) entry fun rescue_stateless_group_purse_funds_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: &0x2::accumulator::AccumulatorRoot, arg6: u64, arg7: address, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg14, 21, rescue_funds_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), arg6, arg7), arg8, arg9, arg10, arg11, arg12, arg13, arg15, arg16);
        assert_group_admin_stateless(arg4, arg3, v0);
        finish_rescue_funds<T0>(arg1, arg2, arg4, arg6, arg7, arg14, v0, arg16);
    }

    public(friend) entry fun rescue_stateless_group_purse_received_to<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = assert_self_signed(arg7, arg8);
        assert_group_admin_stateless(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg7, v0);
    }

    public(friend) entry fun rescue_stateless_group_purse_received_with_passkey<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg6: address, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg2, arg13, 21, rescue_received_payload<T0>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg4), 0x2::transfer::receiving_object_id<0x2::coin::Coin<T0>>(&arg5), arg6), arg7, arg8, arg9, arg10, arg11, arg12, arg14, arg15);
        assert_group_admin_stateless(arg4, arg3, v0);
        finish_rescue_received<T0>(arg1, arg2, arg4, arg5, arg6, arg13, v0);
    }

    // decompiled from Move bytecode v7
}

