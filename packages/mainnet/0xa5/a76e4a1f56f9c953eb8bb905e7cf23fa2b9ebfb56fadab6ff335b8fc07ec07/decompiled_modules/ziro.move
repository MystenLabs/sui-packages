module 0xa5a76e4a1f56f9c953eb8bb905e7cf23fa2b9ebfb56fadab6ff335b8fc07ec07::ziro {
    struct ZIRO has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct OperatorCap has store, key {
        id: 0x2::object::UID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        coin: 0x1::option::Option<0x1::type_name::TypeName>,
        relayer: address,
        fee_address: address,
        fee_bps: u64,
        fee_min: u64,
        min_charge: u64,
        paused: bool,
        test_mode: bool,
        core_pubkey: vector<u8>,
        pcr_sets: 0x2::table::Table<vector<u8>, PcrSet>,
        enclaves: 0x2::table::Table<vector<u8>, Enclave>,
        merchants: 0x2::table::Table<address, bool>,
        releases: 0x2::table::Table<vector<u8>, Release>,
    }

    struct PcrSet has store {
        live: bool,
        added_ms: u64,
    }

    struct Enclave has store {
        pcr_hash: vector<u8>,
        x25519: vector<u8>,
        registered_ms: u64,
    }

    struct Release has store {
        active: bool,
        build_sha256: vector<u8>,
    }

    struct Account has key {
        id: 0x2::object::UID,
        owner: address,
        record_commitment: vector<u8>,
        per_payment_max: u64,
        no_pin_max: u64,
        seq: u64,
        paused: bool,
    }

    struct AccountOpened has copy, drop {
        account: 0x2::object::ID,
        owner: address,
    }

    struct AccountClosed has copy, drop {
        account: 0x2::object::ID,
        owner: address,
    }

    struct CommitmentSet has copy, drop {
        account: 0x2::object::ID,
    }

    struct LimitsSet has copy, drop {
        account: 0x2::object::ID,
        per_payment_max: u64,
        no_pin_max: u64,
    }

    struct Paid has copy, drop {
        account: 0x2::object::ID,
        merchant: address,
        amount: u64,
        fee: u64,
        seq: u64,
        pin_used: bool,
    }

    struct EnclaveRegistered has copy, drop {
        ed25519_pk: vector<u8>,
        pcr_hash: vector<u8>,
    }

    public fun rotate_spender<T0>(arg0: &AdminCap, arg1: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg2: address) {
        0x2::allowance::rotate_spender<0x2::balance::Balance<T0>, ZIRO>(arg1, 0x2::allowance::settings_permit<ZIRO>(0x1::internal::permit<ZIRO>()), arg2);
    }

    fun add_enclave(arg0: &mut Registry, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: u64) {
        assert!(0x1::vector::length<u8>(&arg1) == 32 && 0x1::vector::length<u8>(&arg2) == 32, 23);
        assert!(!0x2::table::contains<vector<u8>, Enclave>(&arg0.enclaves, arg1), 34);
        let v0 = Enclave{
            pcr_hash      : arg3,
            x25519        : arg2,
            registered_ms : arg4,
        };
        0x2::table::add<vector<u8>, Enclave>(&mut arg0.enclaves, arg1, v0);
        let v1 = EnclaveRegistered{
            ed25519_pk : arg1,
            pcr_hash   : arg3,
        };
        0x2::event::emit<EnclaveRegistered>(v1);
    }

    public fun add_merchant(arg0: &OperatorCap, arg1: &mut Registry, arg2: address) {
        if (0x2::table::contains<address, bool>(&arg1.merchants, arg2)) {
            *0x2::table::borrow_mut<address, bool>(&mut arg1.merchants, arg2) = true;
        } else {
            0x2::table::add<address, bool>(&mut arg1.merchants, arg2, true);
        };
    }

    public fun add_pcr_set(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 30);
        assert!(!0x2::table::contains<vector<u8>, PcrSet>(&arg1.pcr_sets, arg2), 32);
        let v0 = PcrSet{
            live     : false,
            added_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::table::add<vector<u8>, PcrSet>(&mut arg1.pcr_sets, arg2, v0);
    }

    public fun add_release(arg0: &OperatorCap, arg1: &mut Registry, arg2: vector<u8>, arg3: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32 && 0x1::vector::length<u8>(&arg3) == 32, 30);
        assert!(!0x2::table::contains<vector<u8>, Release>(&arg1.releases, arg2), 38);
        let v0 = Release{
            active       : true,
            build_sha256 : arg3,
        };
        0x2::table::add<vector<u8>, Release>(&mut arg1.releases, arg2, v0);
    }

    fun check_limits(arg0: u64, arg1: u64) {
        assert!(arg1 <= arg0, 22);
    }

    fun check_pay<T0>(arg0: &Registry, arg1: &Account, arg2: &0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: bool, arg9: &vector<u8>, arg10: &vector<u8>, arg11: bool, arg12: &0x2::clock::Clock) {
        assert!(!arg0.paused, 1);
        assert!(!arg1.paused, 2);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x1::option::contains<0x1::type_name::TypeName>(&arg0.coin, &v0), 3);
        assert!(0x2::table::contains<vector<u8>, Enclave>(&arg0.enclaves, *arg9), 4);
        if (!arg0.test_mode) {
            let v1 = 0x2::table::borrow<vector<u8>, Enclave>(&arg0.enclaves, *arg9).pcr_hash;
            assert!(0x2::table::contains<vector<u8>, PcrSet>(&arg0.pcr_sets, v1) && 0x2::table::borrow<vector<u8>, PcrSet>(&arg0.pcr_sets, v1).live, 5);
        };
        if (arg11) {
            let v2 = pay_message(0x2::object::id<0x2::allowance::Allowance<0x2::balance::Balance<T0>>>(arg2), 0x2::object::id<Account>(arg1), arg3, arg4, arg5, arg6, arg7, arg8);
            assert!(0x2::ed25519::ed25519_verify(arg10, arg9, &v2), 6);
        };
        assert!(0x2::clock::timestamp_ms(arg12) < arg7, 7);
        assert!(arg6 == arg1.seq + 1, 8);
        assert!(arg4 >= arg0.min_charge, 9);
        assert!(arg4 <= arg1.per_payment_max, 10);
        assert!(arg8 || arg4 <= arg1.no_pin_max, 11);
        assert!(arg5 == fee_for(arg0, arg4) && arg5 < arg4, 12);
        assert!(0x2::table::contains<address, bool>(&arg0.merchants, arg3) && *0x2::table::borrow<address, bool>(&arg0.merchants, arg3), 13);
        assert!(0x2::allowance::funder(0x2::allowance::allowance_settings<0x2::balance::Balance<T0>>(arg2)) == arg1.owner, 14);
    }

    public fun close_account(arg0: Account, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 20);
        let Account {
            id                : v0,
            owner             : v1,
            record_commitment : _,
            per_payment_max   : _,
            no_pin_max        : _,
            seq               : _,
            paused            : _,
        } = arg0;
        0x2::object::delete(v0);
        let v7 = AccountClosed{
            account : 0x2::object::id<Account>(&arg0),
            owner   : v1,
        };
        0x2::event::emit<AccountClosed>(v7);
    }

    public fun coin(arg0: &Registry) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.coin
    }

    public fun core_pubkey(arg0: &Registry) : vector<u8> {
        arg0.core_pubkey
    }

    public fun enclave(arg0: &Registry, arg1: vector<u8>) : (vector<u8>, vector<u8>, u64) {
        assert!(0x2::table::contains<vector<u8>, Enclave>(&arg0.enclaves, arg1), 4);
        let v0 = 0x2::table::borrow<vector<u8>, Enclave>(&arg0.enclaves, arg1);
        (v0.pcr_hash, v0.x25519, v0.registered_ms)
    }

    public fun expire_enclave(arg0: &mut Registry, arg1: vector<u8>, arg2: &0x2::clock::Clock) {
        assert!(0x2::table::contains<vector<u8>, Enclave>(&arg0.enclaves, arg1), 4);
        assert!(0x2::clock::timestamp_ms(arg2) >= 0x2::table::borrow<vector<u8>, Enclave>(&arg0.enclaves, arg1).registered_ms + 1209600000, 35);
        let Enclave {
            pcr_hash      : _,
            x25519        : _,
            registered_ms : _,
        } = 0x2::table::remove<vector<u8>, Enclave>(&mut arg0.enclaves, arg1);
    }

    public fun fee_address(arg0: &Registry) : address {
        arg0.fee_address
    }

    public fun fee_bps(arg0: &Registry) : u64 {
        arg0.fee_bps
    }

    public fun fee_for(arg0: &Registry, arg1: u64) : u64 {
        0x1::u64::max((((arg1 as u128) * (arg0.fee_bps as u128) / (10000 as u128)) as u64), arg0.fee_min)
    }

    public fun fee_min(arg0: &Registry) : u64 {
        arg0.fee_min
    }

    public fun has_enclave(arg0: &Registry, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, Enclave>(&arg0.enclaves, arg1)
    }

    public fun has_pcr_set(arg0: &Registry, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, PcrSet>(&arg0.pcr_sets, arg1)
    }

    fun init(arg0: ZIRO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = Registry{
            id          : 0x2::object::new(arg1),
            coin        : 0x1::option::none<0x1::type_name::TypeName>(),
            relayer     : v0,
            fee_address : v0,
            fee_bps     : 0,
            fee_min     : 0,
            min_charge  : 0,
            paused      : false,
            test_mode   : false,
            core_pubkey : b"",
            pcr_sets    : 0x2::table::new<vector<u8>, PcrSet>(arg1),
            enclaves    : 0x2::table::new<vector<u8>, Enclave>(arg1),
            merchants   : 0x2::table::new<address, bool>(arg1),
            releases    : 0x2::table::new<vector<u8>, Release>(arg1),
        };
        0x2::transfer::share_object<Registry>(v1);
        let v2 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<AdminCap>(v2, v0);
        let v3 = OperatorCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<OperatorCap>(v3, v0);
    }

    public fun is_account_paused(arg0: &Account) : bool {
        arg0.paused
    }

    public fun is_live(arg0: &Registry, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, PcrSet>(&arg0.pcr_sets, arg1) && 0x2::table::borrow<vector<u8>, PcrSet>(&arg0.pcr_sets, arg1).live
    }

    public fun is_merchant(arg0: &Registry, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.merchants, arg1) && *0x2::table::borrow<address, bool>(&arg0.merchants, arg1)
    }

    public fun is_paused(arg0: &Registry) : bool {
        arg0.paused
    }

    fun issue_checked<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &Registry, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x1::option::contains<0x1::type_name::TypeName>(&arg1.coin, &v0), 3);
        let v1 = 0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg0);
        let v2 = 0x2::allowance::spender(v1);
        assert!(0x1::option::contains<address>(&v2, &arg1.relayer), 26);
        assert!(0x2::allowance::funder(v1) == 0x2::tx_context::sender(arg2), 27);
        let v3 = 0x2::allowance::rate_limit(v1);
        assert!(0x1::option::is_some<0x2::allowance::RateLimit>(&v3), 28);
        let v4 = 0x2::allowance::expiration_timestamp_ms(v1);
        assert!(0x1::option::is_some<u64>(&v4), 29);
        0x2::allowance::issue<0x2::balance::Balance<T0>, ZIRO>(arg0, 0x2::allowance::settings_permit<ZIRO>(0x1::internal::permit<ZIRO>()), arg2);
    }

    public fun min_charge(arg0: &Registry) : u64 {
        arg0.min_charge
    }

    public fun no_pin_max(arg0: &Account) : u64 {
        arg0.no_pin_max
    }

    public fun open_account<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &Registry, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 21);
        check_limits(arg3, arg4);
        issue_checked<T0>(arg0, arg1, arg5);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = Account{
            id                : 0x2::object::new(arg5),
            owner             : v0,
            record_commitment : arg2,
            per_payment_max   : arg3,
            no_pin_max        : arg4,
            seq               : 0,
            paused            : false,
        };
        let v2 = AccountOpened{
            account : 0x2::object::id<Account>(&v1),
            owner   : v0,
        };
        0x2::event::emit<AccountOpened>(v2);
        0x2::transfer::share_object<Account>(v1);
    }

    public fun owner(arg0: &Account) : address {
        arg0.owner
    }

    public fun pay<T0>(arg0: &Registry, arg1: &mut Account, arg2: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg3: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: bool, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        pay_impl<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, true, arg12, arg13);
    }

    fun pay_impl<T0>(arg0: &Registry, arg1: &mut Account, arg2: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg3: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: bool, arg10: vector<u8>, arg11: vector<u8>, arg12: bool, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        check_pay<T0>(arg0, arg1, arg2, arg4, arg5, arg6, arg7, arg8, arg9, &arg10, &arg11, arg12, arg13);
        arg1.seq = arg7;
        let v0 = 0x2::allowance::app_balance_spend<T0, ZIRO>(arg2, 0x2::allowance::spend_permit<ZIRO>(0x1::internal::permit<ZIRO>()), arg3, arg13, arg14);
        assert!(0x2::balance::value<T0>(&v0) == arg5, 15);
        0x2::balance::send_funds<T0>(v0, arg4);
        if (arg6 > 0) {
            0x2::balance::send_funds<T0>(0x2::balance::split<T0>(&mut v0, arg6), arg0.fee_address);
        } else {
            0x2::balance::destroy_zero<T0>(0x2::balance::split<T0>(&mut v0, arg6));
        };
        let v1 = Paid{
            account  : 0x2::object::id<Account>(arg1),
            merchant : arg4,
            amount   : arg5,
            fee      : arg6,
            seq      : arg7,
            pin_used : arg9,
        };
        0x2::event::emit<Paid>(v1);
    }

    public fun pay_message(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: bool) : vector<u8> {
        let v0 = b"zend-ziro-pay-v1";
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg5));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg6));
        let v1 = if (arg7) {
            1
        } else {
            0
        };
        0x1::vector::push_back<u8>(&mut v0, v1);
        v0
    }

    fun pcr_hash_of(arg0: &0x2::nitro_attestation::NitroAttestationDocument) : vector<u8> {
        let v0 = 0x2::nitro_attestation::pcrs(arg0);
        let v1 = b"";
        let v2 = 0;
        while (v2 < 3) {
            let v3 = false;
            let v4 = 0;
            while (v4 < 0x1::vector::length<0x2::nitro_attestation::PCREntry>(v0)) {
                let v5 = 0x1::vector::borrow<0x2::nitro_attestation::PCREntry>(v0, v4);
                if (0x2::nitro_attestation::index(v5) == v2) {
                    assert!(0x1::vector::length<u8>(0x2::nitro_attestation::value(v5)) == 48, 36);
                    0x1::vector::append<u8>(&mut v1, *0x2::nitro_attestation::value(v5));
                    v3 = true;
                    break
                };
                v4 = v4 + 1;
            };
            assert!(v3, 36);
            v2 = v2 + 1;
        };
        0x1::hash::sha2_256(v1)
    }

    public fun per_payment_max(arg0: &Account) : u64 {
        arg0.per_payment_max
    }

    public fun receipt_message(arg0: vector<u8>, arg1: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0) == 16, 40);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 21);
        let v0 = b"zend-ziro-receipt-v1";
        0x1::vector::append<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        v0
    }

    public fun record_commitment(arg0: &Account) : vector<u8> {
        arg0.record_commitment
    }

    public fun register_enclave(arg0: &mut Registry, arg1: 0x2::nitro_attestation::NitroAttestationDocument, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = *0x2::nitro_attestation::timestamp(&arg1);
        assert!(v1 <= v0 && v0 - v1 <= 600000, 37);
        let v2 = pcr_hash_of(&arg1);
        assert!(0x2::table::contains<vector<u8>, PcrSet>(&arg0.pcr_sets, v2), 31);
        let v3 = 0x2::nitro_attestation::public_key(&arg1);
        let v4 = 0x2::nitro_attestation::user_data(&arg1);
        assert!(0x1::option::is_some<vector<u8>>(v3) && 0x1::option::is_some<vector<u8>>(v4), 36);
        add_enclave(arg0, *0x1::option::borrow<vector<u8>>(v3), *0x1::option::borrow<vector<u8>>(v4), v2, v0);
    }

    public fun register_test_enclave(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock) {
        assert!(arg1.test_mode, 33);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 30);
        add_enclave(arg1, arg2, arg3, arg4, 0x2::clock::timestamp_ms(arg5));
    }

    public fun reissue_allowance<T0>(arg0: &mut Account, arg1: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg2: &Registry, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg0.owner, 20);
        check_limits(arg3, arg4);
        issue_checked<T0>(arg1, arg2, arg5);
        update_limits(arg0, arg3, arg4);
    }

    public fun relayer(arg0: &Registry) : address {
        arg0.relayer
    }

    public fun release(arg0: &Registry, arg1: vector<u8>) : (bool, vector<u8>) {
        assert!(0x2::table::contains<vector<u8>, Release>(&arg0.releases, arg1), 39);
        let v0 = 0x2::table::borrow<vector<u8>, Release>(&arg0.releases, arg1);
        (v0.active, v0.build_sha256)
    }

    public fun remove_enclave(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x2::table::contains<vector<u8>, Enclave>(&arg1.enclaves, arg2), 4);
        let Enclave {
            pcr_hash      : _,
            x25519        : _,
            registered_ms : _,
        } = 0x2::table::remove<vector<u8>, Enclave>(&mut arg1.enclaves, arg2);
    }

    public fun remove_pcr_set(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x2::table::contains<vector<u8>, PcrSet>(&arg1.pcr_sets, arg2), 31);
        let PcrSet {
            live     : _,
            added_ms : _,
        } = 0x2::table::remove<vector<u8>, PcrSet>(&mut arg1.pcr_sets, arg2);
    }

    public fun retire_release(arg0: &OperatorCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x2::table::contains<vector<u8>, Release>(&arg1.releases, arg2), 39);
        0x2::table::borrow_mut<vector<u8>, Release>(&mut arg1.releases, arg2).active = false;
    }

    public fun seq(arg0: &Account) : u64 {
        arg0.seq
    }

    public fun set_account_paused(arg0: &mut Account, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 20);
        arg0.paused = arg1;
    }

    public fun set_coin<T0>(arg0: &AdminCap, arg1: &mut Registry) {
        assert!(0x1::option::is_none<0x1::type_name::TypeName>(&arg1.coin), 25);
        arg1.coin = 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T0>());
    }

    public fun set_commitment(arg0: &mut Account, arg1: vector<u8>, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 20);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 21);
        arg0.record_commitment = arg1;
        let v0 = CommitmentSet{account: 0x2::object::id<Account>(arg0)};
        0x2::event::emit<CommitmentSet>(v0);
    }

    public fun set_core_pubkey(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 23);
        arg1.core_pubkey = arg2;
    }

    public fun set_fee(arg0: &AdminCap, arg1: &mut Registry, arg2: u64, arg3: u64, arg4: u64) {
        assert!(arg2 <= 10000, 24);
        arg1.fee_bps = arg2;
        arg1.fee_min = arg3;
        arg1.min_charge = arg4;
    }

    public fun set_fee_address(arg0: &AdminCap, arg1: &mut Registry, arg2: address) {
        arg1.fee_address = arg2;
    }

    public fun set_limits(arg0: &mut Account, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 20);
        check_limits(arg1, arg2);
        update_limits(arg0, arg1, arg2);
    }

    public fun set_live(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>, arg3: bool) {
        assert!(0x2::table::contains<vector<u8>, PcrSet>(&arg1.pcr_sets, arg2), 31);
        0x2::table::borrow_mut<vector<u8>, PcrSet>(&mut arg1.pcr_sets, arg2).live = arg3;
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Registry, arg2: bool) {
        arg1.paused = arg2;
    }

    public fun set_relayer(arg0: &AdminCap, arg1: &mut Registry, arg2: address) {
        arg1.relayer = arg2;
    }

    public fun set_test_mode(arg0: &AdminCap, arg1: &mut Registry, arg2: bool) {
        arg1.test_mode = arg2;
    }

    public fun suspend_merchant(arg0: &OperatorCap, arg1: &mut Registry, arg2: address) {
        assert!(0x2::table::contains<address, bool>(&arg1.merchants, arg2), 13);
        *0x2::table::borrow_mut<address, bool>(&mut arg1.merchants, arg2) = false;
    }

    public fun test_mode(arg0: &Registry) : bool {
        arg0.test_mode
    }

    fun update_limits(arg0: &mut Account, arg1: u64, arg2: u64) {
        arg0.per_payment_max = arg1;
        arg0.no_pin_max = arg2;
        let v0 = LimitsSet{
            account         : 0x2::object::id<Account>(arg0),
            per_payment_max : arg1,
            no_pin_max      : arg2,
        };
        0x2::event::emit<LimitsSet>(v0);
    }

    // decompiled from Move bytecode v7
}

