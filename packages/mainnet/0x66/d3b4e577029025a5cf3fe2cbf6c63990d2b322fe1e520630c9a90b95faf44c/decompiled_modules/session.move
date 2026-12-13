module 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session {
    struct Sessions has key {
        id: 0x2::object::UID,
        grants: 0x2::table::Table<address, Grant>,
        accounts: 0x2::table::Table<address, Account>,
        version: 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::Min,
    }

    struct Grant has copy, drop, store {
        account: address,
        kind: u8,
        label: 0x1::string::String,
        created_ms: u64,
        expires_ms: u64,
        revoked: bool,
        revoked_ms: u64,
    }

    struct Ended has copy, drop, store {
        session: address,
        ended_ms: u64,
        lapsed: bool,
    }

    struct Account has copy, drop, store {
        passkey: vector<u8>,
        sessions: vector<address>,
        created_ms: u64,
    }

    struct SessionGranted has copy, drop {
        account: address,
        session: address,
        kind: u8,
        label: 0x1::string::String,
        expires_ms: u64,
    }

    struct SessionRevoked has copy, drop {
        account: address,
        session: address,
        by: address,
    }

    struct SessionApproved has copy, drop {
        account: address,
        session: address,
        expires_ms: u64,
    }

    struct PasskeyAdded has copy, drop {
        account: address,
        pk_id: address,
        label: 0x1::string::String,
    }

    struct PasskeyRemoved has copy, drop {
        account: address,
        pk_id: address,
        by_pk_id: address,
    }

    struct PasskeyBinding has copy, drop, store {
        account: address,
        active: bool,
    }

    struct PasskeyRecord has copy, drop, store {
        public_key: vector<u8>,
        pk_id: address,
        label: 0x1::string::String,
        added_ms: u64,
    }

    struct ApprovalKey has copy, drop, store {
        account: address,
        session: address,
    }

    struct Approval has copy, drop, store {
        expires_ms: u64,
        label: 0x1::string::String,
        approved_ms: u64,
    }

    struct PasskeySitesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PasskeySites has copy, drop, store {
        any_site: bool,
        sites: vector<PasskeySite>,
    }

    struct PasskeySite has copy, drop, store {
        origin: 0x1::string::String,
        domain: 0x1::string::String,
        domain_hash: vector<u8>,
    }

    struct PasskeySitesSet has copy, drop {
        any_site: bool,
        origins: vector<0x1::string::String>,
        domains: vector<0x1::string::String>,
    }

    struct AccountScopeKey has copy, drop, store {
        account: address,
    }

    struct AccountScoped has copy, drop {
        account: address,
        origin: 0x1::string::String,
        domain: 0x1::string::String,
    }

    struct ActionNonceKey has copy, drop, store {
        account: address,
    }

    public(friend) entry fun accept(arg0: &mut Sessions, arg1: address, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = ApprovalKey{
            account : arg1,
            session : v0,
        };
        assert!(0x2::dynamic_field::exists<ApprovalKey>(&arg0.id, v1), 14);
        let Approval {
            expires_ms  : v2,
            label       : v3,
            approved_ms : _,
        } = 0x2::dynamic_field::remove<ApprovalKey, Approval>(&mut arg0.id, v1);
        add_grant(arg0, arg1, v0, 1, b"", v2, v3, arg2);
    }

    public fun account_of(arg0: &Sessions, arg1: address, arg2: &0x2::clock::Clock) : address {
        if (is_live(arg0, arg1, arg2)) {
            0x2::table::borrow<address, Grant>(&arg0.grants, arg1).account
        } else {
            arg1
        }
    }

    public fun account_passkey(arg0: &Sessions, arg1: address) : vector<u8> {
        0x2::table::borrow<address, Account>(&arg0.accounts, arg1).passkey
    }

    public fun account_passkeys(arg0: &Sessions, arg1: address) : vector<PasskeyRecord> {
        let v0 = pk_list_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<vector<u8>, vector<PasskeyRecord>>(&arg0.id, v0)
        } else if (is_passkey_account(arg0, arg1)) {
            let v2 = 0x2::table::borrow<address, Account>(&arg0.accounts, arg1);
            let v3 = PasskeyRecord{
                public_key : v2.passkey,
                pk_id      : arg1,
                label      : 0x1::string::utf8(b""),
                added_ms   : v2.created_ms,
            };
            let v4 = 0x1::vector::empty<PasskeyRecord>();
            0x1::vector::push_back<PasskeyRecord>(&mut v4, v3);
            v4
        } else {
            0x1::vector::empty<PasskeyRecord>()
        }
    }

    public fun account_record(arg0: &Sessions, arg1: address) : Account {
        *0x2::table::borrow<address, Account>(&arg0.accounts, arg1)
    }

    public fun account_scope(arg0: &Sessions, arg1: address) : 0x1::option::Option<PasskeySite> {
        let v0 = AccountScopeKey{account: arg1};
        if (0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v0)) {
            0x1::option::some<PasskeySite>(*0x2::dynamic_field::borrow<AccountScopeKey, PasskeySite>(&arg0.id, v0))
        } else {
            0x1::option::none<PasskeySite>()
        }
    }

    public fun account_sessions(arg0: &Sessions, arg1: address) : vector<address> {
        0x2::table::borrow<address, Account>(&arg0.accounts, arg1).sessions
    }

    public fun action_challenge(arg0: &Sessions, arg1: u8, arg2: &vector<u8>, arg3: u64, arg4: u64) : vector<u8> {
        let v0 = b"reef-action:v1";
        let v1 = 0x2::object::id<Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::push_back<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, *arg2);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        0x2::hash::blake2b256(&v0)
    }

    public fun action_nonce(arg0: &Sessions, arg1: address) : u64 {
        let v0 = ActionNonceKey{account: arg1};
        if (0x2::dynamic_field::exists<ActionNonceKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<ActionNonceKey, u64>(&arg0.id, v0)
        } else {
            0
        }
    }

    public fun actor(arg0: &Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        account_of(arg0, 0x2::tx_context::sender(arg2), arg1)
    }

    fun add_grant(arg0: &mut Sessions, arg1: address, arg2: address, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: 0x1::string::String, arg7: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg7);
        assert!(arg2 != arg1, 6);
        assert!(arg5 > v0, 1);
        assert!(arg5 <= v0 + 7776000000, 2);
        assert!(0x1::string::length(&arg6) <= 64, 7);
        assert!(!0x2::table::contains<address, Grant>(&arg0.grants, arg1), 10);
        assert!(!0x2::table::contains<address, Account>(&arg0.accounts, arg2), 3);
        assert!(!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_bind_name(arg2)), 3);
        assert!(!0x2::table::contains<address, Account>(&arg0.accounts, arg1) || 0x1::vector::is_empty<u8>(&0x2::table::borrow<address, Account>(&arg0.accounts, arg1).passkey) == 0x1::vector::is_empty<u8>(&arg4), 17);
        if (0x2::table::contains<address, Grant>(&arg0.grants, arg2)) {
            let v1 = 0x2::table::borrow_mut<address, Grant>(&mut arg0.grants, arg2);
            assert!(v1.account == arg1, 3);
            assert!(!v1.revoked, 4);
            if (arg5 > v1.expires_ms) {
                v1.expires_ms = arg5;
            };
            v1.label = arg6;
        } else {
            let v2 = Grant{
                account    : arg1,
                kind       : arg3,
                label      : arg6,
                created_ms : v0,
                expires_ms : arg5,
                revoked    : false,
                revoked_ms : 0,
            };
            0x2::table::add<address, Grant>(&mut arg0.grants, arg2, v2);
        };
        if (!0x2::table::contains<address, Account>(&arg0.accounts, arg1)) {
            let v3 = Account{
                passkey    : b"",
                sessions   : vector[],
                created_ms : v0,
            };
            0x2::table::add<address, Account>(&mut arg0.accounts, arg1, v3);
        };
        prune(arg0, arg1, v0);
        forget_ended(arg0, arg1, arg2);
        let v4 = 0x2::table::borrow_mut<address, Account>(&mut arg0.accounts, arg1);
        if (0x1::vector::is_empty<u8>(&v4.passkey) && !0x1::vector::is_empty<u8>(&arg4)) {
            v4.passkey = arg4;
        };
        if (!0x1::vector::contains<address>(&v4.sessions, &arg2)) {
            0x1::vector::push_back<address>(&mut v4.sessions, arg2);
        };
        assert!(0x1::vector::length<address>(&v4.sessions) <= 32, 8);
        let v5 = 0x2::table::borrow<address, Grant>(&arg0.grants, arg2);
        let v6 = SessionGranted{
            account    : arg1,
            session    : arg2,
            kind       : v5.kind,
            label      : v5.label,
            expires_ms : v5.expires_ms,
        };
        0x2::event::emit<SessionGranted>(v6);
    }

    public(friend) entry fun add_passkey(arg0: &mut Sessions, arg1: address, arg2: vector<u8>, arg3: 0x1::string::String, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert!(0x1::string::length(&arg3) <= 64, 7);
        let v0 = 0x2::bcs::to_bytes<address>(&arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(&arg3));
        let (v1, _) = verify_action_with_key(arg0, 8, v0, arg4, arg5, arg6, arg7, arg8, arg9, arg13, arg14);
        assert!(v1 == arg1, 29);
        ensure_passkey_records(arg0, arg1);
        let v3 = bind_passkey_challenge(arg0, arg1, arg4, arg5, &arg2, &arg3);
        let v4 = verify_on_account_site(arg0, arg1, &arg2, &arg10, &arg11, &arg12, &v3);
        let v5 = pk_bind_name(v4);
        assert!(!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v5), 23);
        assert!(!0x2::table::contains<address, Account>(&arg0.accounts, v4), 23);
        assert!(!0x2::table::contains<address, Grant>(&arg0.grants, v4), 23);
        let v6 = 0x2::dynamic_field::borrow_mut<vector<u8>, vector<PasskeyRecord>>(&mut arg0.id, pk_list_name(arg1));
        assert!(0x1::vector::length<PasskeyRecord>(v6) < 8, 24);
        let v7 = PasskeyRecord{
            public_key : arg2,
            pk_id      : v4,
            label      : arg3,
            added_ms   : 0x2::clock::timestamp_ms(arg13),
        };
        0x1::vector::push_back<PasskeyRecord>(v6, v7);
        let v8 = PasskeyBinding{
            account : arg1,
            active  : true,
        };
        0x2::dynamic_field::add<vector<u8>, PasskeyBinding>(&mut arg0.id, v5, v8);
        let v9 = PasskeyAdded{
            account : arg1,
            pk_id   : v4,
            label   : arg3,
        };
        0x2::event::emit_authenticated<PasskeyAdded>(v9);
    }

    public(friend) entry fun approve(arg0: &mut Sessions, arg1: address, arg2: u64, arg3: 0x1::string::String, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        assert!(arg1 != v0, 6);
        assert!(arg2 > v1, 1);
        assert!(arg2 <= v1 + 7776000000, 2);
        assert!(0x1::string::length(&arg3) <= 64, 7);
        let v2 = ApprovalKey{
            account : v0,
            session : arg1,
        };
        let v3 = Approval{
            expires_ms  : arg2,
            label       : arg3,
            approved_ms : v1,
        };
        if (0x2::dynamic_field::exists<ApprovalKey>(&arg0.id, v2)) {
            *0x2::dynamic_field::borrow_mut<ApprovalKey, Approval>(&mut arg0.id, v2) = v3;
        } else {
            0x2::dynamic_field::add<ApprovalKey, Approval>(&mut arg0.id, v2, v3);
        };
        let v4 = SessionApproved{
            account    : v0,
            session    : arg1,
            expires_ms : arg2,
        };
        0x2::event::emit<SessionApproved>(v4);
    }

    public(friend) fun assert_current(arg0: &Sessions) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::check(&arg0.version);
    }

    public fun bind_passkey_challenge(arg0: &Sessions, arg1: address, arg2: u64, arg3: u64, arg4: &vector<u8>, arg5: &0x1::string::String) : vector<u8> {
        let v0 = b"reef-bind-passkey:v1";
        let v1 = 0x2::object::id<Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg5));
        0x2::hash::blake2b256(&v0)
    }

    fun bind_scope(arg0: &mut Sessions, arg1: address, arg2: address, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        let v0 = PasskeySite{
            origin      : arg3,
            domain      : arg4,
            domain_hash : 0x1::hash::sha2_256(*0x1::string::as_bytes(&arg4)),
        };
        let v1 = AccountScopeKey{account: arg1};
        if (0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v1)) {
            let v2 = 0x2::dynamic_field::borrow<AccountScopeKey, PasskeySite>(&arg0.id, v1);
            assert!(v2.origin == v0.origin && v2.domain_hash == v0.domain_hash, 30);
        } else {
            assert!(arg1 == arg2 && !0x2::table::contains<address, Account>(&arg0.accounts, arg1), 30);
            0x2::dynamic_field::add<AccountScopeKey, PasskeySite>(&mut arg0.id, v1, v0);
            let v3 = AccountScoped{
                account : arg1,
                origin  : arg3,
                domain  : arg4,
            };
            0x2::event::emit_authenticated<AccountScoped>(v3);
        };
    }

    public fun consent_message(arg0: &Sessions, arg1: address, arg2: address) : vector<u8> {
        let v0 = b"reef-session-consent:v1";
        let v1 = 0x2::object::id<Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        v0
    }

    fun domain_ok(arg0: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg0);
        if (v0 == 0 || v0 > 253) {
            return false
        };
        let v1 = if (*0x1::vector::borrow<u8>(arg0, 0) == 46) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, v0 - 1) == 46) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, 0) == 45) {
            true
        } else {
            *0x1::vector::borrow<u8>(arg0, v0 - 1) == 45
        };
        if (v1) {
            return false
        };
        let v2 = false;
        let v3 = 0;
        let v4 = 0;
        while (v4 < v0) {
            let v5 = *0x1::vector::borrow<u8>(arg0, v4);
            if (!host_char(v5)) {
                return false
            };
            if (v5 == 46) {
                if (*0x1::vector::borrow<u8>(arg0, v4 + 1) == 46) {
                    return false
                };
                v2 = false;
                v3 = v3 + 1;
            } else if (v5 >= 97 && v5 <= 122) {
                v2 = true;
            };
            v4 = v4 + 1;
        };
        v2 && (v3 > 0 || *arg0 == b"localhost")
    }

    public fun ended_keep_ms() : u64 {
        7776000000
    }

    public fun ended_lapsed(arg0: &Ended) : bool {
        arg0.lapsed
    }

    public fun ended_ms(arg0: &Ended) : u64 {
        arg0.ended_ms
    }

    fun ended_name(arg0: address) : vector<u8> {
        let v0 = b"ended:";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg0));
        v0
    }

    public fun ended_session(arg0: &Ended) : address {
        arg0.session
    }

    public fun ended_sessions(arg0: &Sessions, arg1: address) : vector<Ended> {
        let v0 = ended_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<vector<u8>, vector<Ended>>(&arg0.id, v0)
        } else {
            0x1::vector::empty<Ended>()
        }
    }

    fun ensure_passkey_records(arg0: &mut Sessions, arg1: address) {
        let v0 = pk_list_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            return
        };
        let v1 = 0x2::table::borrow<address, Account>(&arg0.accounts, arg1);
        assert!(!0x1::vector::is_empty<u8>(&v1.passkey), 17);
        let v2 = pk_bind_name(arg1);
        if (!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v2)) {
            let v3 = PasskeyBinding{
                account : arg1,
                active  : true,
            };
            0x2::dynamic_field::add<vector<u8>, PasskeyBinding>(&mut arg0.id, v2, v3);
        };
        let v4 = PasskeyRecord{
            public_key : v1.passkey,
            pk_id      : arg1,
            label      : 0x1::string::utf8(b""),
            added_ms   : v1.created_ms,
        };
        let v5 = 0x1::vector::empty<PasskeyRecord>();
        0x1::vector::push_back<PasskeyRecord>(&mut v5, v4);
        0x2::dynamic_field::add<vector<u8>, vector<PasskeyRecord>>(&mut arg0.id, v0, v5);
    }

    fun forget_ended(arg0: &mut Sessions, arg1: address, arg2: address) {
        let v0 = ended_name(arg1);
        if (!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            return
        };
        let v1 = 0x2::dynamic_field::borrow_mut<vector<u8>, vector<Ended>>(&mut arg0.id, v0);
        let v2 = 0;
        while (v2 < 0x1::vector::length<Ended>(v1)) {
            if (0x1::vector::borrow<Ended>(v1, v2).session == arg2) {
                0x1::vector::remove<Ended>(v1, v2);
                continue
            };
            v2 = v2 + 1;
        };
        if (0x1::vector::is_empty<Ended>(v1)) {
            0x2::dynamic_field::remove<vector<u8>, vector<Ended>>(&mut arg0.id, v0);
        };
    }

    public(friend) entry fun grant(arg0: &mut Sessions, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = session_address(&arg1);
        let v2 = if (0x1::vector::length<u8>(&arg2) == 64) {
            let v3 = consent_message(arg0, v0, v1);
            0x2::ecdsa_r1::secp256r1_verify(&arg2, &arg1, &v3, 1)
        } else {
            false
        };
        assert!(v2, 11);
        add_grant(arg0, v0, v1, 1, b"", arg3, arg4, arg5);
    }

    public fun grant_account(arg0: &Grant) : address {
        arg0.account
    }

    public fun grant_challenge(arg0: &Sessions, arg1: address, arg2: u64, arg3: &0x1::string::String) : vector<u8> {
        let v0 = b"reef-session:v1";
        let v1 = 0x2::object::id<Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg3));
        0x2::hash::blake2b256(&v0)
    }

    public fun grant_created_ms(arg0: &Grant) : u64 {
        arg0.created_ms
    }

    public fun grant_expires_ms(arg0: &Grant) : u64 {
        arg0.expires_ms
    }

    public fun grant_kind(arg0: &Grant) : u8 {
        arg0.kind
    }

    public fun grant_label(arg0: &Grant) : &0x1::string::String {
        &arg0.label
    }

    public fun grant_of(arg0: &Sessions, arg1: address) : Grant {
        *0x2::table::borrow<address, Grant>(&arg0.grants, arg1)
    }

    public fun grant_revoked(arg0: &Grant) : bool {
        arg0.revoked
    }

    public fun grant_revoked_ms(arg0: &Grant) : u64 {
        arg0.revoked_ms
    }

    public(friend) entry fun grant_with_passkey(arg0: &mut Sessions, arg1: address, arg2: u64, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert!(0x2::tx_context::sender(arg9) == arg1, 12);
        let v0 = grant_challenge(arg0, arg1, arg2, &arg3);
        let (v1, v2, v3) = site_lists(arg0);
        let v4 = v3;
        let v5 = v2;
        let v6 = resolve_grant_passkey(arg0, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::webauthn::verify_for_site(&arg4, &arg5, &arg6, &arg7, &v0, v1, &v5, &v4));
        let v7 = AccountScopeKey{account: v6};
        assert!(!0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v7), 30);
        add_grant(arg0, v6, arg1, 2, arg4, arg2, arg3, arg8);
        ensure_passkey_records(arg0, v6);
    }

    public(friend) entry fun grant_with_scoped_passkey(arg0: &mut Sessions, arg1: address, arg2: u64, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert!(0x2::tx_context::sender(arg11) == arg1, 12);
        assert!(scoped_site_ok(0x1::string::as_bytes(&arg4), 0x1::string::as_bytes(&arg5), passkey_any_site(arg0)), 31);
        let v0 = grant_challenge(arg0, arg1, arg2, &arg3);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::webauthn::verify_scoped(&arg6, &arg7, &arg8, &arg9, &v0, 0x1::string::as_bytes(&arg4), 0x1::string::as_bytes(&arg5));
        let v2 = resolve_grant_passkey(arg0, v1);
        bind_scope(arg0, v2, v1, arg4, arg5);
        add_grant(arg0, v2, arg1, 2, arg6, arg2, arg3, arg10);
        ensure_passkey_records(arg0, v2);
    }

    public fun has_account(arg0: &Sessions, arg1: address) : bool {
        0x2::table::contains<address, Account>(&arg0.accounts, arg1)
    }

    public fun has_approval(arg0: &Sessions, arg1: address, arg2: address) : bool {
        let v0 = ApprovalKey{
            account : arg1,
            session : arg2,
        };
        0x2::dynamic_field::exists<ApprovalKey>(&arg0.id, v0)
    }

    public fun has_grant(arg0: &Sessions, arg1: address) : bool {
        0x2::table::contains<address, Grant>(&arg0.grants, arg1)
    }

    public fun has_passkey_binding(arg0: &Sessions, arg1: address) : bool {
        0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_bind_name(arg1)) || is_passkey_account(arg0, arg1)
    }

    fun has_prefix(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg1);
        if (0x1::vector::length<u8>(arg0) < v0) {
            return false
        };
        let v1 = 0;
        while (v1 < v0) {
            if (*0x1::vector::borrow<u8>(arg0, v1) != *0x1::vector::borrow<u8>(arg1, v1)) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    fun has_suffix(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg1);
        let v1 = 0x1::vector::length<u8>(arg0);
        if (v1 < v0) {
            return false
        };
        let v2 = 0;
        while (v2 < v0) {
            if (*0x1::vector::borrow<u8>(arg0, v1 - v0 + v2) != *0x1::vector::borrow<u8>(arg1, v2)) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    fun host_char(arg0: u8) : bool {
        if (arg0 >= 97 && arg0 <= 122) {
            true
        } else if (arg0 >= 48 && arg0 <= 57) {
            true
        } else if (arg0 == 45) {
            true
        } else {
            arg0 == 46
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        share_new(false, arg0);
    }

    public fun is_live(arg0: &Sessions, arg1: address, arg2: &0x2::clock::Clock) : bool {
        if (!0x2::table::contains<address, Grant>(&arg0.grants, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<address, Grant>(&arg0.grants, arg1);
        !v0.revoked && 0x2::clock::timestamp_ms(arg2) < v0.expires_ms
    }

    public fun is_passkey_account(arg0: &Sessions, arg1: address) : bool {
        0x2::table::contains<address, Account>(&arg0.accounts, arg1) && !0x1::vector::is_empty<u8>(&0x2::table::borrow<address, Account>(&arg0.accounts, arg1).passkey)
    }

    public fun is_platform_passkey_account(arg0: &Sessions, arg1: address) : bool {
        if (is_passkey_account(arg0, arg1)) {
            let v1 = AccountScopeKey{account: arg1};
            !0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v1)
        } else {
            false
        }
    }

    public fun is_scoped_passkey_account(arg0: &Sessions, arg1: address) : bool {
        let v0 = AccountScopeKey{account: arg1};
        0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v0)
    }

    public fun kind_direct() : u8 {
        1
    }

    public fun kind_passkey() : u8 {
        2
    }

    public fun max_action_ahead_ms() : u64 {
        600000
    }

    public fun max_ended() : u64 {
        32
    }

    public fun max_passkey_sites() : u64 {
        8
    }

    public fun max_passkeys() : u64 {
        8
    }

    public fun max_ttl_ms() : u64 {
        7776000000
    }

    public fun min_version(arg0: &Sessions) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::value(&arg0.version)
    }

    public fun new_passkey_remove_cooldown_ms() : u64 {
        86400000
    }

    public fun passkey_account(arg0: &Sessions, arg1: address) : 0x1::option::Option<address> {
        let v0 = pk_bind_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            0x1::option::some<address>(0x2::dynamic_field::borrow<vector<u8>, PasskeyBinding>(&arg0.id, v0).account)
        } else if (is_passkey_account(arg0, arg1) && !0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_list_name(arg1))) {
            0x1::option::some<address>(arg1)
        } else {
            0x1::option::none<address>()
        }
    }

    public fun passkey_active(arg0: &Sessions, arg1: address) : bool {
        let v0 = pk_bind_name(arg1);
        0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0) && 0x2::dynamic_field::borrow<vector<u8>, PasskeyBinding>(&arg0.id, v0).active || is_passkey_account(arg0, arg1) && !0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_list_name(arg1))
    }

    public fun passkey_any_site(arg0: &Sessions) : bool {
        let v0 = PasskeySitesKey{dummy_field: false};
        !0x2::dynamic_field::exists<PasskeySitesKey>(&arg0.id, v0) || 0x2::dynamic_field::borrow<PasskeySitesKey, PasskeySites>(&arg0.id, v0).any_site
    }

    public fun passkey_record_added_ms(arg0: &PasskeyRecord) : u64 {
        arg0.added_ms
    }

    public fun passkey_record_label(arg0: &PasskeyRecord) : &0x1::string::String {
        &arg0.label
    }

    public fun passkey_record_pk_id(arg0: &PasskeyRecord) : address {
        arg0.pk_id
    }

    public fun passkey_record_public_key(arg0: &PasskeyRecord) : vector<u8> {
        arg0.public_key
    }

    public fun passkey_sites(arg0: &Sessions) : vector<PasskeySite> {
        let v0 = PasskeySitesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PasskeySitesKey>(&arg0.id, v0)) {
            0x2::dynamic_field::borrow<PasskeySitesKey, PasskeySites>(&arg0.id, v0).sites
        } else {
            0x1::vector::empty<PasskeySite>()
        }
    }

    public fun passkey_sites_set(arg0: &Sessions) : bool {
        let v0 = PasskeySitesKey{dummy_field: false};
        0x2::dynamic_field::exists<PasskeySitesKey>(&arg0.id, v0)
    }

    fun pk_bind_name(arg0: address) : vector<u8> {
        let v0 = b"pk_bind:";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg0));
        v0
    }

    fun pk_list_name(arg0: address) : vector<u8> {
        let v0 = b"pk_list:";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg0));
        v0
    }

    fun prune(arg0: &mut Sessions, arg1: address, arg2: u64) {
        let v0 = 0x2::table::borrow<address, Account>(&arg0.accounts, arg1).sessions;
        let v1 = vector[];
        let v2 = 0x1::vector::empty<Ended>();
        let v3 = 0;
        while (v3 < 0x1::vector::length<address>(&v0)) {
            let v4 = *0x1::vector::borrow<address>(&v0, v3);
            let v5 = 0x2::table::borrow<address, Grant>(&arg0.grants, v4);
            if (!v5.revoked && arg2 < v5.expires_ms) {
                0x1::vector::push_back<address>(&mut v1, v4);
            } else {
                let v6 = v5.revoked && v5.revoked_ms < v5.expires_ms;
                let v7 = if (v6) {
                    v5.revoked_ms
                } else {
                    v5.expires_ms
                };
                let v8 = Ended{
                    session  : v4,
                    ended_ms : v7,
                    lapsed   : !v6,
                };
                0x1::vector::push_back<Ended>(&mut v2, v8);
            };
            v3 = v3 + 1;
        };
        0x2::table::borrow_mut<address, Account>(&mut arg0.accounts, arg1).sessions = v1;
        let v9 = ended_name(arg1);
        let v10 = 0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v9);
        if (0x1::vector::is_empty<Ended>(&v2) && !v10) {
            return
        };
        let v11 = if (v10) {
            0x2::dynamic_field::remove<vector<u8>, vector<Ended>>(&mut arg0.id, v9)
        } else {
            0x1::vector::empty<Ended>()
        };
        let v12 = v11;
        0x1::vector::append<Ended>(&mut v12, v2);
        let v13 = 0x1::vector::empty<Ended>();
        let v14 = 0;
        while (v14 < 0x1::vector::length<Ended>(&v12)) {
            if (arg2 < 0x1::vector::borrow<Ended>(&v12, v14).ended_ms + 7776000000) {
                0x1::vector::push_back<Ended>(&mut v13, *0x1::vector::borrow<Ended>(&v12, v14));
            };
            v14 = v14 + 1;
        };
        while (0x1::vector::length<Ended>(&v13) > 32) {
            let v15 = 0;
            let v16 = 1;
            while (v16 < 0x1::vector::length<Ended>(&v13)) {
                v16 = v16 + 1;
            };
            0x1::vector::remove<Ended>(&mut v13, v15);
        };
        if (!0x1::vector::is_empty<Ended>(&v13)) {
            0x2::dynamic_field::add<vector<u8>, vector<Ended>>(&mut arg0.id, v9, v13);
        };
    }

    public(friend) entry fun remove_passkey(arg0: &mut Sessions, arg1: address, arg2: address, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        let v0 = 0x2::bcs::to_bytes<address>(&arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        let (v1, v2) = verify_action_with_key(arg0, 9, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        assert!(v1 == arg1, 29);
        ensure_passkey_records(arg0, arg1);
        let v3 = 0x2::clock::timestamp_ms(arg9);
        let v4 = 0x2::dynamic_field::borrow_mut<vector<u8>, vector<PasskeyRecord>>(&mut arg0.id, pk_list_name(arg1));
        let v5 = 0x1::vector::length<PasskeyRecord>(v4);
        assert!(v5 > 1, 25);
        assert!(v2 != arg2, 26);
        let v6 = 0;
        while (v6 < v5) {
            let _ = 0x1::vector::borrow<PasskeyRecord>(v4, v6).pk_id;
            v6 = v6 + 1;
        };
        assert!(v5 < v5, 22);
        assert!(v5 < v5, 28);
        let v8 = 0x1::vector::borrow<PasskeyRecord>(v4, v5).added_ms;
        if (v8 > 0x1::vector::borrow<PasskeyRecord>(v4, v5).added_ms) {
            assert!(v3 >= v8 && v3 - v8 >= 86400000, 27);
        };
        0x1::vector::remove<PasskeyRecord>(v4, v5);
        0x2::table::borrow_mut<address, Account>(&mut arg0.accounts, arg1).passkey = 0x1::vector::borrow<PasskeyRecord>(v4, 0).public_key;
        0x2::dynamic_field::borrow_mut<vector<u8>, PasskeyBinding>(&mut arg0.id, pk_bind_name(arg2)).active = false;
        let v9 = PasskeyRemoved{
            account  : arg1,
            pk_id    : arg2,
            by_pk_id : v2,
        };
        0x2::event::emit_authenticated<PasskeyRemoved>(v9);
    }

    fun resolve_active_passkey(arg0: &Sessions, arg1: address) : address {
        let v0 = pk_bind_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            let v2 = 0x2::dynamic_field::borrow<vector<u8>, PasskeyBinding>(&arg0.id, v0);
            assert!(v2.active, 22);
            v2.account
        } else {
            if (0x2::table::contains<address, Account>(&arg0.accounts, arg1)) {
                assert!(!0x1::vector::is_empty<u8>(&0x2::table::borrow<address, Account>(&arg0.accounts, arg1).passkey), 17);
                assert!(!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_list_name(arg1)), 22);
            };
            arg1
        }
    }

    fun resolve_grant_passkey(arg0: &Sessions, arg1: address) : address {
        let v0 = pk_bind_name(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, v0)) {
            let v2 = 0x2::dynamic_field::borrow<vector<u8>, PasskeyBinding>(&arg0.id, v0);
            assert!(v2.active, 22);
            v2.account
        } else {
            if (0x2::table::contains<address, Account>(&arg0.accounts, arg1)) {
                assert!(!0x1::vector::is_empty<u8>(&0x2::table::borrow<address, Account>(&arg0.accounts, arg1).passkey), 17);
                assert!(!0x2::dynamic_field::exists<vector<u8>>(&arg0.id, pk_list_name(arg1)), 23);
            };
            arg1
        }
    }

    public(friend) entry fun revoke(arg0: &mut Sessions, arg1: address, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert!(0x2::table::contains<address, Grant>(&arg0.grants, arg1), 9);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = 0x2::table::borrow<address, Grant>(&arg0.grants, arg1).account;
        let v3 = if (v1 == v2) {
            true
        } else if (v1 == arg1) {
            true
        } else {
            is_live(arg0, v1, arg2) && 0x2::table::borrow<address, Grant>(&arg0.grants, v1).account == v2
        };
        assert!(v3, 5);
        let v4 = 0x2::table::borrow_mut<address, Grant>(&mut arg0.grants, arg1);
        if (!v4.revoked) {
            v4.revoked = true;
            v4.revoked_ms = v0;
        };
        prune(arg0, v2, v0);
        let v5 = SessionRevoked{
            account : v2,
            session : arg1,
            by      : v1,
        };
        0x2::event::emit_authenticated<SessionRevoked>(v5);
    }

    fun scoped_site_ok(arg0: &vector<u8>, arg1: &vector<u8>, arg2: bool) : bool {
        if (site_ok(arg0, arg1)) {
            if (arg2) {
                true
            } else {
                let v1 = b"https://";
                has_prefix(arg0, &v1)
            }
        } else {
            false
        }
    }

    public fun session_address(arg0: &vector<u8>) : address {
        assert!(0x1::vector::length<u8>(arg0) == 33 && (*0x1::vector::borrow<u8>(arg0, 0) == 2 || *0x1::vector::borrow<u8>(arg0, 0) == 3), 13);
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 2);
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Sessions, arg2: u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::raise(0x2::object::id<Sessions>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_passkey_sites(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Sessions, arg2: bool, arg3: vector<0x1::string::String>, arg4: vector<0x1::string::String>) {
        assert_current(arg1);
        let v0 = 0x1::vector::length<0x1::string::String>(&arg3);
        assert!(arg2 == v0 == 0, 16);
        assert!(0x1::vector::length<0x1::string::String>(&arg4) == v0 && v0 <= 8, 15);
        let v1 = 0x1::vector::empty<PasskeySite>();
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<0x1::string::String>(&arg3, v2);
            let v4 = *0x1::vector::borrow<0x1::string::String>(&arg4, v2);
            assert!(site_ok(0x1::string::as_bytes(&v3), 0x1::string::as_bytes(&v4)), 15);
            let v5 = 0;
            while (v5 < v2) {
                assert!(*0x1::vector::borrow<0x1::string::String>(&arg3, v5) != v3, 15);
                v5 = v5 + 1;
            };
            let v6 = PasskeySite{
                origin      : v3,
                domain      : v4,
                domain_hash : 0x1::hash::sha2_256(*0x1::string::as_bytes(&v4)),
            };
            0x1::vector::push_back<PasskeySite>(&mut v1, v6);
            v2 = v2 + 1;
        };
        let v7 = PasskeySitesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PasskeySitesKey>(&arg1.id, v7)) {
            0x2::dynamic_field::remove<PasskeySitesKey, PasskeySites>(&mut arg1.id, v7);
        };
        let v8 = PasskeySites{
            any_site : arg2,
            sites    : v1,
        };
        0x2::dynamic_field::add<PasskeySitesKey, PasskeySites>(&mut arg1.id, v7, v8);
        let v9 = PasskeySitesSet{
            any_site : arg2,
            origins  : arg3,
            domains  : arg4,
        };
        0x2::event::emit<PasskeySitesSet>(v9);
    }

    fun share_new(arg0: bool, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Sessions{
            id       : 0x2::object::new(arg1),
            grants   : 0x2::table::new<address, Grant>(arg1),
            accounts : 0x2::table::new<address, Account>(arg1),
            version  : 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::new(),
        };
        let v1 = PasskeySitesKey{dummy_field: false};
        let v2 = PasskeySites{
            any_site : arg0,
            sites    : 0x1::vector::empty<PasskeySite>(),
        };
        0x2::dynamic_field::add<PasskeySitesKey, PasskeySites>(&mut v0.id, v1, v2);
        0x2::transfer::share_object<Sessions>(v0);
    }

    public fun site_domain(arg0: &PasskeySite) : 0x1::string::String {
        arg0.domain
    }

    public fun site_domain_hash(arg0: &PasskeySite) : vector<u8> {
        arg0.domain_hash
    }

    fun site_lists(arg0: &Sessions) : (bool, vector<vector<u8>>, vector<vector<u8>>) {
        let v0 = passkey_sites(arg0);
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x1::vector::length<PasskeySite>(&v0)) {
            let v4 = 0x1::vector::borrow<PasskeySite>(&v0, v3);
            0x1::vector::push_back<vector<u8>>(&mut v1, *0x1::string::as_bytes(&v4.origin));
            0x1::vector::push_back<vector<u8>>(&mut v2, v4.domain_hash);
            v3 = v3 + 1;
        };
        (passkey_any_site(arg0), v1, v2)
    }

    fun site_ok(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        if (!domain_ok(arg1)) {
            return false
        };
        let v0 = 0x1::vector::length<u8>(arg0);
        if (v0 > 128) {
            return false
        };
        let v1 = b"https://";
        let v2 = if (has_prefix(arg0, &v1)) {
            8
        } else {
            let v3 = b"http://";
            if (has_prefix(arg0, &v3)) {
                7
            } else {
                return false
            }
        };
        let v4 = v2;
        while (v4 < v0 && *0x1::vector::borrow<u8>(arg0, v4) != 58) {
            if (!host_char(*0x1::vector::borrow<u8>(arg0, v4))) {
                return false
            };
            v4 = v4 + 1;
        };
        if (v4 < v0) {
            let v5 = v0 - v4 - 1;
            if (v5 == 0 || v5 > 5) {
                return false
            };
            let v6 = v4 + 1;
            while (v6 < v0) {
                if (*0x1::vector::borrow<u8>(arg0, v6) < 48 || *0x1::vector::borrow<u8>(arg0, v6) > 57) {
                    return false
                };
                v6 = v6 + 1;
            };
        };
        let v7 = b"";
        let v8 = v2;
        while (v8 < v4) {
            0x1::vector::push_back<u8>(&mut v7, *0x1::vector::borrow<u8>(arg0, v8));
            v8 = v8 + 1;
        };
        if (!domain_ok(&v7)) {
            return false
        };
        let v9 = b".";
        0x1::vector::append<u8>(&mut v9, *arg1);
        if (v7 != *arg1 && !has_suffix(&v7, &v9)) {
            return false
        };
        let v10 = if (v2 == 7) {
            if (v7 != b"localhost") {
                let v11 = b".localhost";
                !has_suffix(&v7, &v11)
            } else {
                false
            }
        } else {
            false
        };
        if (v10) {
            return false
        };
        true
    }

    public fun site_origin(arg0: &PasskeySite) : 0x1::string::String {
        arg0.origin
    }

    public(friend) fun verify_action(arg0: &mut Sessions, arg1: u8, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : address {
        let (v0, _) = verify_action_with_key(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        v0
    }

    public fun verify_action_for<T0: drop>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut Sessions, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : address {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_action_auth<T0>(arg1, arg3);
        let (v0, _) = verify_action_with_key(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        v0
    }

    fun verify_action_with_key(arg0: &mut Sessions, arg1: u8, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : (address, address) {
        assert_current(arg0);
        let v0 = 0x2::clock::timestamp_ms(arg9);
        assert!(arg4 > v0, 18);
        assert!(arg4 <= v0 + 600000, 19);
        let v1 = 0x2::tx_context::sender(arg10);
        assert!(is_live(arg0, v1, arg9) && 0x2::table::borrow<address, Grant>(&arg0.grants, v1).kind == 2, 21);
        let v2 = 0x2::table::borrow<address, Grant>(&arg0.grants, v1).account;
        let v3 = action_challenge(arg0, arg1, &arg2, arg3, arg4);
        let v4 = verify_on_account_site(arg0, v2, &arg5, &arg6, &arg7, &arg8, &v3);
        let v5 = resolve_active_passkey(arg0, v4);
        assert!(v5 == v2, 21);
        assert!(action_nonce(arg0, v5) == arg3, 20);
        let v6 = ActionNonceKey{account: v5};
        if (0x2::dynamic_field::exists<ActionNonceKey>(&arg0.id, v6)) {
            *0x2::dynamic_field::borrow_mut<ActionNonceKey, u64>(&mut arg0.id, v6) = arg3 + 1;
        } else {
            0x2::dynamic_field::add<ActionNonceKey, u64>(&mut arg0.id, v6, arg3 + 1);
        };
        (v5, v4)
    }

    fun verify_on_account_site(arg0: &Sessions, arg1: address, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>, arg5: &vector<u8>, arg6: &vector<u8>) : address {
        let v0 = AccountScopeKey{account: arg1};
        if (0x2::dynamic_field::exists<AccountScopeKey>(&arg0.id, v0)) {
            let v2 = 0x2::dynamic_field::borrow<AccountScopeKey, PasskeySite>(&arg0.id, v0);
            assert!(scoped_site_ok(0x1::string::as_bytes(&v2.origin), 0x1::string::as_bytes(&v2.domain), passkey_any_site(arg0)), 31);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::webauthn::verify_scoped(arg2, arg3, arg4, arg5, arg6, 0x1::string::as_bytes(&v2.origin), 0x1::string::as_bytes(&v2.domain))
        } else {
            let (v3, v4, v5) = site_lists(arg0);
            let v6 = v5;
            let v7 = v4;
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::webauthn::verify_for_site(arg2, arg3, arg4, arg5, arg6, v3, &v7, &v6)
        }
    }

    // decompiled from Move bytecode v7
}

