module 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session {
    struct SessionRegistry has key {
        id: 0x2::object::UID,
    }

    struct RegistryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AllowanceKey has copy, drop, store {
        fan_vault: 0x2::object::ID,
        spender: 0x1::type_name::TypeName,
    }

    struct SessionAllowance has key {
        id: 0x2::object::UID,
        fan_vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        cap: 0x1::option::Option<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>,
        spender: 0x1::type_name::TypeName,
        limit: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money,
        expires_at_ms: u64,
    }

    struct SessionCharge has copy, drop {
        reason: u8,
        raw: u64,
        fee_raw: u64,
    }

    struct SessionOpened has copy, drop {
        allowance: 0x2::object::ID,
        fan_vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        limit: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money,
        raw_limit: u64,
        spender: 0x1::type_name::TypeName,
        expires_at_ms: u64,
    }

    struct SessionRenewed has copy, drop {
        allowance: 0x2::object::ID,
        fan_vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        limit: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money,
        raw_limit: u64,
        spender: 0x1::type_name::TypeName,
        expires_at_ms: u64,
    }

    struct SessionClosed has copy, drop {
        allowance: 0x2::object::ID,
        fan_vault: 0x2::object::ID,
    }

    struct SessionCharged has copy, drop {
        allowance: 0x2::object::ID,
        spender: 0x1::type_name::TypeName,
        fan_vault: 0x2::object::ID,
        creator_vault: 0x2::object::ID,
        amount: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money,
        memo: vector<u8>,
        label: u8,
        coin_type: 0x1::type_name::TypeName,
        raw_total: u64,
        raw_creator_proceeds: u64,
        raw_fee: u64,
        rate: u64,
        rate_decimals: u8,
    }

    public fun allowance_address(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x1::type_name::TypeName) : address {
        let v0 = AllowanceKey{
            fan_vault : arg1,
            spender   : arg2,
        };
        0x2::derived_object::derive_address<AllowanceKey>(arg0, v0)
    }

    public fun allowance_cap_id(arg0: &SessionAllowance) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::option::is_some<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap)) {
            0x1::option::some<0x2::object::ID>(cap_id(arg0))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun allowance_coin_type(arg0: &SessionAllowance) : 0x1::type_name::TypeName {
        arg0.coin_type
    }

    public fun allowance_expires_at_ms(arg0: &SessionAllowance) : u64 {
        arg0.expires_at_ms
    }

    public fun allowance_fan_vault(arg0: &SessionAllowance) : 0x2::object::ID {
        arg0.fan_vault
    }

    public fun allowance_is_open(arg0: &SessionAllowance) : bool {
        0x1::option::is_some<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap)
    }

    public fun allowance_limit(arg0: &SessionAllowance) : 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money {
        arg0.limit
    }

    public fun allowance_spender(arg0: &SessionAllowance) : 0x1::type_name::TypeName {
        arg0.spender
    }

    fun cap_id(arg0: &SessionAllowance) : 0x2::object::ID {
        0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(0x1::option::borrow<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap))
    }

    fun charge<T0>(arg0: &SessionAllowance, arg1: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg2: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg3: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg5: u64, arg6: u64, arg7: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot, arg8: vector<u8>, arg9: u8, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : SessionCharge {
        0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::pay_out<T0>(arg1, arg3, arg6, 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::spend<T0>(arg2, 0x1::option::borrow<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap), arg5, arg10, arg11), arg11);
        let v0 = SessionCharged{
            allowance            : 0x2::object::id<SessionAllowance>(arg0),
            spender              : arg0.spender,
            fan_vault            : arg0.fan_vault,
            creator_vault        : 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg3),
            amount               : arg4,
            memo                 : arg8,
            label                : arg9,
            coin_type            : 0x1::type_name::with_defining_ids<T0>(),
            raw_total            : arg5,
            raw_creator_proceeds : arg5 - arg6,
            raw_fee              : arg6,
            rate                 : 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::snapshot_rate(&arg7),
            rate_decimals        : 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::snapshot_rate_decimals(&arg7),
        };
        0x2::event::emit<SessionCharged>(v0);
        SessionCharge{
            reason  : 0,
            raw     : arg5,
            fee_raw : arg6,
        }
    }

    public fun charge_fee_raw(arg0: &SessionCharge) : u64 {
        arg0.fee_raw
    }

    public fun charge_raw(arg0: &SessionCharge) : u64 {
        arg0.raw
    }

    public fun charge_reason(arg0: &SessionCharge) : u8 {
        arg0.reason
    }

    fun check_charge<T0, T1, T2>(arg0: &SessionAllowance, arg1: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg2: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg3: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg5: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg6: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg7: &0x2::clock::Clock) : (u8, u64, u64, 0x1::option::Option<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot>) {
        if (0x1::type_name::with_defining_ids<T2>() != arg0.spender) {
            return refusal(1)
        };
        if (0x2::clock::timestamp_ms(arg7) >= arg0.expires_at_ms) {
            return refusal(2)
        };
        if (arg0.fan_vault != 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg3) || arg0.coin_type != 0x1::type_name::with_defining_ids<T1>()) {
            return refusal(3)
        };
        if (!0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::is_creator_vault(arg4, arg5)) {
            return refusal(4)
        };
        let (v0, v1, v2) = 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::try_gross_units<T0, T1>(arg1, arg2, arg6, arg7);
        let v3 = v2;
        if (0x1::option::is_none<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot>(&v3)) {
            return refusal(5)
        };
        if (v0 == 0) {
            return refusal(8)
        };
        let v4 = if (0x1::option::is_none<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap)) {
            true
        } else if (0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::is_rate_limited<T1>(arg3, cap_id(arg0))) {
            true
        } else {
            0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::available_allowance<T1>(arg3, cap_id(arg0), arg7) < v0
        };
        if (v4) {
            return refusal(6)
        };
        (0, v0, v1, v3)
    }

    fun check_terms<T0, T1>(arg0: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg1: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg2: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::assert_tip_payment<0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg0, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), arg6);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        assert!(arg4 > v0, 13835622748992438275);
        assert!(arg4 - v0 <= 1800000, 13835904232559214597);
        assert!(0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::money_currency(&arg2) == 0x1::type_name::with_defining_ids<T0>(), 13836467186807865353);
        let (v1, _) = 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::to_coin_units<T1>(arg1, arg2, arg5);
        assert!(v1 > 0, 13836185720420958215);
        assert!(v1 <= arg3, 13836748674669608971);
        v1
    }

    public fun close(arg0: &mut SessionAllowance, arg1: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: &mut 0x2::tx_context::TxContext) {
        0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::assert_tip_payment<0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), arg2);
        assert!(arg0.fan_vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1), 13835340797274226689);
        if (0x1::option::is_none<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap)) {
            return
        };
        0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::renounce(arg1, 0x1::option::extract<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&mut arg0.cap), arg2);
        let v0 = SessionClosed{
            allowance : 0x2::object::id<SessionAllowance>(arg0),
            fan_vault : arg0.fan_vault,
        };
        0x2::event::emit<SessionClosed>(v0);
    }

    public fun create_registry(arg0: &mut 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg1: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicyAdminCap) {
        let v0 = RegistryKey{dummy_field: false};
        let v1 = SessionRegistry{id: 0x2::derived_object::claim<RegistryKey>(0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::admin_uid_mut(arg0, arg1), v0)};
        0x2::transfer::share_object<SessionRegistry>(v1);
    }

    fun is_package_type(arg0: &0x1::type_name::TypeName) : bool {
        if (0x1::type_name::is_primitive(arg0)) {
            return false
        };
        let v0 = 0x1::type_name::address_string(arg0);
        v0 != 0x2::address::to_ascii_string(@0x1) && v0 != 0x2::address::to_ascii_string(@0x2)
    }

    public fun max_session_lifetime_ms() : u64 {
        1800000
    }

    public fun open<T0, T1, T2: drop>(arg0: &mut SessionRegistry, arg1: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg3: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T2>();
        assert!(is_package_type(&v0), 13837029286358024205);
        let v1 = check_terms<T0, T1>(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        let v2 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1);
        let v3 = AllowanceKey{
            fan_vault : v2,
            spender   : v0,
        };
        let v4 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::mint_tip_payment_cap<0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), arg7);
        0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::set_tip_payment_allowance<T1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), &v4, v1, arg5, arg6, arg7);
        let v5 = SessionAllowance{
            id            : 0x2::derived_object::claim<AllowanceKey>(&mut arg0.id, v3),
            fan_vault     : v2,
            coin_type     : 0x1::type_name::with_defining_ids<T1>(),
            cap           : 0x1::option::some<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(v4),
            spender       : v0,
            limit         : arg3,
            expires_at_ms : arg5,
        };
        let v6 = SessionOpened{
            allowance     : 0x2::object::id<SessionAllowance>(&v5),
            fan_vault     : v2,
            coin_type     : v5.coin_type,
            limit         : arg3,
            raw_limit     : v1,
            spender       : v5.spender,
            expires_at_ms : arg5,
        };
        0x2::event::emit<SessionOpened>(v6);
        0x2::transfer::share_object<SessionAllowance>(v5);
    }

    public fun reason_charged() : u8 {
        0
    }

    public fun reason_expired() : u8 {
        2
    }

    public fun reason_no_allowance() : u8 {
        6
    }

    public fun reason_no_funds() : u8 {
        7
    }

    public fun reason_no_rate() : u8 {
        5
    }

    public fun reason_not_creator() : u8 {
        4
    }

    public fun reason_wrong_spender() : u8 {
        1
    }

    public fun reason_wrong_vault() : u8 {
        3
    }

    public fun reason_zero_amount() : u8 {
        8
    }

    fun refusal(arg0: u8) : (u8, u64, u64, 0x1::option::Option<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot>) {
        (arg0, 0, 0, 0x1::option::none<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot>())
    }

    fun refused(arg0: u8) : SessionCharge {
        SessionCharge{
            reason  : arg0,
            raw     : 0,
            fee_raw : 0,
        }
    }

    public fun registry_address(arg0: 0x2::object::ID) : address {
        let v0 = RegistryKey{dummy_field: false};
        0x2::derived_object::derive_address<RegistryKey>(arg0, v0)
    }

    public fun renew<T0, T1>(arg0: &mut SessionAllowance, arg1: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg3: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = check_terms<T0, T1>(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        assert!(arg0.fan_vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1), 13835340646950371329);
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        if (0x1::option::is_none<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap)) {
            0x1::option::fill<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&mut arg0.cap, 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::mint_tip_payment_cap<0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), arg7));
        } else if (arg0.coin_type != v1) {
            0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::revoke_tip_payment<0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), cap_id(arg0), arg7);
        };
        0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::set_tip_payment_allowance<T1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipPayment>(arg1, 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::tip_payment(), 0x1::option::borrow<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::SpenderCap>(&arg0.cap), v0, arg5, arg6, arg7);
        arg0.coin_type = v1;
        arg0.limit = arg3;
        arg0.expires_at_ms = arg5;
        let v2 = SessionRenewed{
            allowance     : 0x2::object::id<SessionAllowance>(arg0),
            fan_vault     : arg0.fan_vault,
            coin_type     : v1,
            limit         : arg3,
            raw_limit     : v0,
            spender       : arg0.spender,
            expires_at_ms : arg5,
        };
        0x2::event::emit<SessionRenewed>(v2);
    }

    public fun try_charge<T0, T1, T2: drop>(arg0: &SessionAllowance, arg1: T2, arg2: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg3: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg4: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg5: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg6: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg7: &0x2::accumulator::AccumulatorRoot, arg8: 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::Money, arg9: vector<u8>, arg10: u8, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : SessionCharge {
        let (v0, v1, v2, v3) = check_charge<T0, T1, T2>(arg0, arg2, arg3, arg4, arg5, arg6, arg8, arg11);
        if (v0 != 0) {
            return refused(v0)
        };
        if (0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::spendable_now<T1>(arg4, arg7, cap_id(arg0), arg11) < v1) {
            return refused(7)
        };
        charge<T1>(arg0, arg2, arg4, arg6, arg8, v1, v2, 0x1::option::destroy_some<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::RateSnapshot>(v3), arg9, arg10, arg11, arg12)
    }

    // decompiled from Move bytecode v7
}

