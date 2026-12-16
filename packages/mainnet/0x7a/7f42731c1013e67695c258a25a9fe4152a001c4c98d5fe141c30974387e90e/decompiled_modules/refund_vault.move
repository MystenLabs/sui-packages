module 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault {
    struct RefundVault<phantom T0> has key {
        id: 0x2::object::UID,
        payment_key: vector<u8>,
        funds: 0x2::balance::Balance<T0>,
        refund_to: address,
        recipient: address,
        chain_id: u64,
        decide_by_ms: u64,
        release_at_ms: u64,
        state: u8,
        arbiter_pubkey: vector<u8>,
        arbiter_nonce: u64,
    }

    struct RefundOperatorCap has key {
        id: 0x2::object::UID,
    }

    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct RefundConfig has key {
        id: 0x2::object::UID,
        arbiter_pubkey: vector<u8>,
    }

    struct SeenPaymentKeys has copy, drop, store {
        dummy_field: bool,
    }

    struct PackageVersionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RevokedArbiterPubkeys has copy, drop, store {
        dummy_field: bool,
    }

    struct ActiveOperatorCap has copy, drop, store {
        dummy_field: bool,
    }

    struct VaultOpened has copy, drop {
        vault: 0x2::object::ID,
        payment_key: vector<u8>,
        refund_to: address,
        recipient: address,
        amount: u64,
        decide_by_ms: u64,
        release_at_ms: u64,
        coin_type: 0x1::ascii::String,
    }

    struct RefundExecuted has copy, drop {
        vault: 0x2::object::ID,
        payment_key: vector<u8>,
        refund_to: address,
        amount: u64,
        auth_kind: u8,
        coin_type: 0x1::ascii::String,
    }

    struct VaultReleased has copy, drop {
        vault: 0x2::object::ID,
        payment_key: vector<u8>,
        recipient: address,
        amount: u64,
        coin_type: 0x1::ascii::String,
    }

    struct ArbiterPubkeyRevoked has copy, drop {
        config: 0x2::object::ID,
        pubkey: vector<u8>,
    }

    struct OperatorCapReplaced has copy, drop {
        config: 0x2::object::ID,
        previous_cap_id: 0x1::option::Option<0x2::object::ID>,
        new_cap_id: 0x2::object::ID,
        recipient: address,
    }

    struct OperatorCapRevoked has copy, drop {
        config: 0x2::object::ID,
        revoked_cap_id: 0x2::object::ID,
    }

    public fun balance<T0>(arg0: &RefundVault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun active_operator_cap_id(arg0: &RefundConfig) : 0x1::option::Option<0x2::object::ID> {
        let v0 = ActiveOperatorCap{dummy_field: false};
        if (0x2::dynamic_field::exists<ActiveOperatorCap>(&arg0.id, v0)) {
            let v2 = ActiveOperatorCap{dummy_field: false};
            *0x2::dynamic_field::borrow<ActiveOperatorCap, 0x1::option::Option<0x2::object::ID>>(&arg0.id, v2)
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    fun append_address(arg0: &mut vector<u8>, arg1: address) {
        0x1::vector::append<u8>(arg0, 0x2::bcs::to_bytes<address>(&arg1));
    }

    fun append_u64(arg0: &mut vector<u8>, arg1: u64) {
        0x1::vector::append<u8>(arg0, 0x2::bcs::to_bytes<u64>(&arg1));
    }

    fun append_vec(arg0: &mut vector<u8>, arg1: vector<u8>) {
        0x1::vector::append<u8>(arg0, 0x2::bcs::to_bytes<vector<u8>>(&arg1));
    }

    public fun approval_domain() : vector<u8> {
        b"suipay:refund-approval:v1"
    }

    public fun arbiter_nonce<T0>(arg0: &RefundVault<T0>) : u64 {
        arg0.arbiter_nonce
    }

    public fun arbiter_nonce_used<T0>(arg0: &RefundVault<T0>) : bool {
        arg0.arbiter_nonce != 0
    }

    public fun arbiter_pubkey<T0>(arg0: &RefundVault<T0>) : vector<u8> {
        arg0.arbiter_pubkey
    }

    fun assert_active_operator_cap(arg0: &RefundConfig, arg1: &RefundOperatorCap) {
        assert!(active_operator_cap_id(arg0) == 0x1::option::some<0x2::object::ID>(0x2::object::id<RefundOperatorCap>(arg1)), 29);
    }

    fun assert_authorized<T0>(arg0: &RefundVault<T0>) {
        assert!(arg0.state == 0, 1);
    }

    fun assert_refundable<T0>(arg0: &RefundVault<T0>, arg1: &0x2::clock::Clock) {
        assert_authorized<T0>(arg0);
        assert!(0x2::clock::timestamp_ms(arg1) < arg0.release_at_ms, 2);
    }

    fun assert_vault_fields<T0>(arg0: &0x2::coin::Coin<T0>, arg1: &vector<u8>, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: &vector<u8>) {
        assert!(arg2 != @0x0, 5);
        assert!(arg3 != @0x0, 6);
        assert!(arg4 < arg5, 7);
        assert!(0x2::coin::value<T0>(arg0) > 0, 4);
        let v0 = 0x1::vector::length<u8>(arg1);
        assert!(v0 > 0 && v0 <= 64, 8);
        assert!(0x1::vector::length<u8>(arg6) == 32, 9);
    }

    public fun assert_version(arg0: &RefundConfig) {
        assert!(read_version(&arg0.id) == 1, 25);
    }

    public fun asset_type_hash<T0>() : vector<u8> {
        let v0 = b"suipay:coin-type:v1";
        0x1::vector::push_back<u8>(&mut v0, 0);
        0x1::vector::append<u8>(&mut v0, b"0x");
        0x1::vector::append<u8>(&mut v0, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())));
        0x1::hash::sha2_256(v0)
    }

    public fun auth_arbiter() : u8 {
        1
    }

    public fun auth_operator() : u8 {
        0
    }

    public fun can_refund<T0>(arg0: &RefundVault<T0>, arg1: &0x2::clock::Clock) : bool {
        arg0.state == 0 && 0x2::clock::timestamp_ms(arg1) < arg0.release_at_ms
    }

    public fun can_release<T0>(arg0: &RefundVault<T0>, arg1: &0x2::clock::Clock) : bool {
        arg0.state == 0 && 0x2::clock::timestamp_ms(arg1) >= arg0.release_at_ms
    }

    public fun chain_id<T0>(arg0: &RefundVault<T0>) : u64 {
        arg0.chain_id
    }

    public fun compute_payment_key(arg0: u64, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: address, arg5: vector<u8>) : vector<u8> {
        let v0 = b"";
        let v1 = &mut v0;
        append_vec(v1, b"suipay:payment-key:v1");
        let v2 = &mut v0;
        append_u64(v2, arg0);
        let v3 = &mut v0;
        append_address(v3, arg1);
        let v4 = &mut v0;
        append_vec(v4, arg2);
        let v5 = &mut v0;
        append_vec(v5, arg3);
        let v6 = &mut v0;
        append_address(v6, arg4);
        let v7 = &mut v0;
        append_vec(v7, arg5);
        0x1::hash::sha2_256(v0)
    }

    public fun config_arbiter_pubkey(arg0: &RefundConfig) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0.arbiter_pubkey) == 32, 9);
        arg0.arbiter_pubkey
    }

    public fun config_version(arg0: &RefundConfig) : u64 {
        read_version(&arg0.id)
    }

    public(friend) fun create_vault_derived<T0, T1: copy + drop + store>(arg0: &mut 0x2::object::UID, arg1: T1, arg2: &RefundConfig, arg3: 0x2::coin::Coin<T0>, arg4: vector<u8>, arg5: address, arg6: address, arg7: u64, arg8: u64, arg9: u64, arg10: vector<u8>) : 0x2::object::ID {
        assert_version(arg2);
        assert!(!is_arbiter_pubkey_revoked(arg2, &arg10), 28);
        assert_vault_fields<T0>(&arg3, &arg4, arg5, arg6, arg8, arg9, &arg10);
        let v0 = RefundVault<T0>{
            id             : 0x2::derived_object::claim<T1>(arg0, arg1),
            payment_key    : arg4,
            funds          : 0x2::coin::into_balance<T0>(arg3),
            refund_to      : arg5,
            recipient      : arg6,
            chain_id       : arg7,
            decide_by_ms   : arg8,
            release_at_ms  : arg9,
            state          : 0,
            arbiter_pubkey : arg10,
            arbiter_nonce  : 0,
        };
        share_new_vault<T0>(v0, 0x2::coin::value<T0>(&arg3))
    }

    public fun deadlines_from_windows(arg0: &0x2::clock::Clock, arg1: u64, arg2: u64) : (u64, u64) {
        assert!(arg1 > 0, 21);
        assert!(arg2 > 0, 21);
        assert!(arg2 <= 172800000, 23);
        assert!(arg1 < arg2, 7);
        let v0 = 0x2::clock::timestamp_ms(arg0);
        let v1 = v0 + arg1;
        let v2 = v0 + arg2;
        assert!(v1 < v2, 7);
        (v1, v2)
    }

    public fun decide_by_ms<T0>(arg0: &RefundVault<T0>) : u64 {
        arg0.decide_by_ms
    }

    fun do_refund<T0>(arg0: &mut RefundVault<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = drain<T0>(arg0, arg2);
        arg0.state = 1;
        let v2 = RefundExecuted{
            vault       : 0x2::object::id<RefundVault<T0>>(arg0),
            payment_key : arg0.payment_key,
            refund_to   : arg0.refund_to,
            amount      : v0,
            auth_kind   : arg1,
            coin_type   : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<RefundExecuted>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v1, arg0.refund_to);
    }

    fun drain<T0>(arg0: &mut RefundVault<T0>, arg1: &mut 0x2::tx_context::TxContext) : (u64, 0x2::coin::Coin<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0.funds);
        assert!(v0 > 0, 17);
        (v0, 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.funds), arg1))
    }

    public fun encode_refund_approval(arg0: u64, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: address, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: u64, arg11: address) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg8);
        assert!(v0 > 0 && v0 <= 64, 18);
        assert!(0x1::vector::length<u8>(&arg9) == 32, 9);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 14);
        assert!(is_allowed_reason(&arg7), 19);
        let v1 = b"";
        let v2 = &mut v1;
        append_vec(v2, b"suipay:refund-approval:v1");
        let v3 = &mut v1;
        append_u64(v3, arg0);
        let v4 = &mut v1;
        append_address(v4, arg1);
        let v5 = &mut v1;
        append_vec(v5, arg2);
        let v6 = &mut v1;
        append_vec(v6, arg3);
        let v7 = &mut v1;
        append_u64(v7, arg4);
        let v8 = &mut v1;
        append_address(v8, arg5);
        let v9 = &mut v1;
        append_u64(v9, arg6);
        let v10 = &mut v1;
        append_vec(v10, arg7);
        let v11 = &mut v1;
        append_vec(v11, arg8);
        let v12 = &mut v1;
        append_vec(v12, arg9);
        let v13 = &mut v1;
        append_u64(v13, arg10);
        let v14 = &mut v1;
        append_address(v14, arg11);
        v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = RefundOperatorCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<RefundOperatorCap>(v1, v0);
        let v2 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v2, v0);
        let v3 = RefundConfig{
            id             : 0x2::object::new(arg0),
            arbiter_pubkey : b"",
        };
        let v4 = &mut v3.id;
        init_version(v4);
        let v5 = &mut v3.id;
        set_active_operator_cap_raw(v5, 0x1::option::some<0x2::object::ID>(0x2::object::id<RefundOperatorCap>(&v1)));
        0x2::transfer::share_object<RefundConfig>(v3);
    }

    public(friend) fun init_version(arg0: &mut 0x2::object::UID) {
        let v0 = PackageVersionKey{dummy_field: false};
        0x2::dynamic_field::add<PackageVersionKey, u64>(arg0, v0, 1);
    }

    fun is_allowed_reason(arg0: &vector<u8>) : bool {
        if (*arg0 == b"delivery_failure") {
            true
        } else if (*arg0 == b"merchant_initiated") {
            true
        } else if (*arg0 == b"arbiter_approved") {
            true
        } else {
            *arg0 == b"reconciler_timeout"
        }
    }

    public fun is_arbiter_pubkey_revoked(arg0: &RefundConfig, arg1: &vector<u8>) : bool {
        let v0 = RevokedArbiterPubkeys{dummy_field: false};
        if (!0x2::dynamic_field::exists<RevokedArbiterPubkeys>(&arg0.id, v0)) {
            return false
        };
        let v1 = RevokedArbiterPubkeys{dummy_field: false};
        0x2::table::contains<vector<u8>, bool>(0x2::dynamic_field::borrow<RevokedArbiterPubkeys, 0x2::table::Table<vector<u8>, bool>>(&arg0.id, v1), *arg1)
    }

    public fun is_authorized<T0>(arg0: &RefundVault<T0>) : bool {
        arg0.state == 0
    }

    public(friend) fun migrate(arg0: &AdminCap, arg1: &mut RefundConfig) {
        let v0 = &mut arg1.id;
        migrate_uid(arg0, v0);
    }

    public(friend) fun migrate_uid(arg0: &AdminCap, arg1: &mut 0x2::object::UID) {
        assert!(read_version(arg1) < 1, 26);
        set_version_raw(arg1, 1);
    }

    public(friend) fun package_id() : address {
        0x1::type_name::original_id<RefundConfig>()
    }

    public fun package_version() : u64 {
        1
    }

    public fun payment_key<T0>(arg0: &RefundVault<T0>) : vector<u8> {
        arg0.payment_key
    }

    public fun payment_key_domain() : vector<u8> {
        b"suipay:payment-key:v1"
    }

    fun peel_approval(arg0: &vector<u8>) : (vector<u8>, u64, address, vector<u8>, vector<u8>, u64, address, u64, vector<u8>, vector<u8>, vector<u8>, u64, address) {
        let v0 = 0x2::bcs::new(*arg0);
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::length<u8>(&v1) == 32, 16);
        let v2 = 0x2::bcs::new(v1);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_address(&mut v2))
    }

    public(friend) fun read_version(arg0: &0x2::object::UID) : u64 {
        let v0 = PackageVersionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PackageVersionKey>(arg0, v0)) {
            let v2 = PackageVersionKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PackageVersionKey, u64>(arg0, v2)
        } else {
            1
        }
    }

    public fun recipient<T0>(arg0: &RefundVault<T0>) : address {
        arg0.recipient
    }

    public fun refund_to<T0>(arg0: &RefundVault<T0>) : address {
        arg0.refund_to
    }

    public fun refund_versioned<T0>(arg0: &RefundConfig, arg1: &mut RefundVault<T0>, arg2: &RefundOperatorCap, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_active_operator_cap(arg0, arg2);
        assert_refundable<T0>(arg1, arg3);
        do_refund<T0>(arg1, 0, arg4);
    }

    public fun refund_with_arbiter_versioned<T0>(arg0: &RefundConfig, arg1: &mut RefundVault<T0>, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_refundable<T0>(arg1, arg4);
        assert!(arg1.arbiter_nonce == 0, 15);
        assert!(0x1::vector::length<u8>(&arg3) == 64, 10);
        assert!(0x1::vector::length<u8>(&arg1.arbiter_pubkey) == 32, 9);
        assert!(!is_arbiter_pubkey_revoked(arg0, &arg1.arbiter_pubkey), 28);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg1.arbiter_pubkey, &arg2), 11);
        let (v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12) = peel_approval(&arg2);
        let v13 = v9;
        let v14 = v8;
        assert!(v0 == b"suipay:refund-approval:v1", 12);
        assert!(v2 == package_id(), 13);
        assert!(v1 == arg1.chain_id, 20);
        assert!(v12 == 0x2::object::id_address<RefundVault<T0>>(arg1), 14);
        assert!(v3 == arg1.payment_key, 14);
        assert!(v4 == asset_type_hash<T0>(), 14);
        assert!(v5 == 0x2::balance::value<T0>(&arg1.funds), 14);
        assert!(v6 == arg1.refund_to, 14);
        assert!(v7 == arg1.release_at_ms, 14);
        assert!(v10 == arg1.arbiter_pubkey, 14);
        assert!(is_allowed_reason(&v14), 19);
        let v15 = 0x1::vector::length<u8>(&v13);
        assert!(v15 > 0 && v15 <= 64, 18);
        assert!(v11 > 0, 22);
        arg1.arbiter_nonce = v11;
        do_refund<T0>(arg1, 1, arg5);
    }

    public fun release_at_ms<T0>(arg0: &RefundVault<T0>) : u64 {
        arg0.release_at_ms
    }

    public fun release_to_recipient_versioned<T0>(arg0: &RefundConfig, arg1: &mut RefundVault<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_authorized<T0>(arg1);
        assert!(0x2::clock::timestamp_ms(arg2) >= arg1.release_at_ms, 3);
        let (v0, v1) = drain<T0>(arg1, arg3);
        arg1.state = 2;
        let v2 = VaultReleased{
            vault       : 0x2::object::id<RefundVault<T0>>(arg1),
            payment_key : arg1.payment_key,
            recipient   : arg1.recipient,
            amount      : v0,
            coin_type   : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<VaultReleased>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v1, arg1.recipient);
    }

    public fun replace_operator_cap(arg0: &AdminCap, arg1: &mut RefundConfig, arg2: address, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_version(arg1);
        assert!(arg2 != @0x0, 30);
        let v0 = RefundOperatorCap{id: 0x2::object::new(arg3)};
        let v1 = 0x2::object::id<RefundOperatorCap>(&v0);
        let v2 = &mut arg1.id;
        set_active_operator_cap_raw(v2, 0x1::option::some<0x2::object::ID>(v1));
        0x2::transfer::transfer<RefundOperatorCap>(v0, arg2);
        let v3 = OperatorCapReplaced{
            config          : 0x2::object::id<RefundConfig>(arg1),
            previous_cap_id : active_operator_cap_id(arg1),
            new_cap_id      : v1,
            recipient       : arg2,
        };
        0x2::event::emit<OperatorCapReplaced>(v3);
        v1
    }

    public fun revoke_arbiter_pubkey(arg0: &AdminCap, arg1: &mut RefundConfig, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 9);
        let v0 = RevokedArbiterPubkeys{dummy_field: false};
        if (!0x2::dynamic_field::exists<RevokedArbiterPubkeys>(&arg1.id, v0)) {
            let v1 = RevokedArbiterPubkeys{dummy_field: false};
            0x2::dynamic_field::add<RevokedArbiterPubkeys, 0x2::table::Table<vector<u8>, bool>>(&mut arg1.id, v1, 0x2::table::new<vector<u8>, bool>(arg3));
        };
        let v2 = RevokedArbiterPubkeys{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<RevokedArbiterPubkeys, 0x2::table::Table<vector<u8>, bool>>(&mut arg1.id, v2);
        assert!(!0x2::table::contains<vector<u8>, bool>(v3, arg2), 28);
        0x2::table::add<vector<u8>, bool>(v3, arg2, true);
        if (arg1.arbiter_pubkey == arg2) {
            arg1.arbiter_pubkey = b"";
        };
        let v4 = ArbiterPubkeyRevoked{
            config : 0x2::object::id<RefundConfig>(arg1),
            pubkey : arg2,
        };
        0x2::event::emit<ArbiterPubkeyRevoked>(v4);
    }

    public fun revoke_operator_cap(arg0: &AdminCap, arg1: &mut RefundConfig) {
        assert_version(arg1);
        let v0 = active_operator_cap_id(arg1);
        assert!(0x1::option::is_some<0x2::object::ID>(&v0), 29);
        let v1 = &mut arg1.id;
        set_active_operator_cap_raw(v1, 0x1::option::none<0x2::object::ID>());
        let v2 = OperatorCapRevoked{
            config         : 0x2::object::id<RefundConfig>(arg1),
            revoked_cap_id : 0x1::option::destroy_some<0x2::object::ID>(v0),
        };
        0x2::event::emit<OperatorCapRevoked>(v2);
    }

    fun set_active_operator_cap_raw(arg0: &mut 0x2::object::UID, arg1: 0x1::option::Option<0x2::object::ID>) {
        let v0 = ActiveOperatorCap{dummy_field: false};
        if (0x2::dynamic_field::exists<ActiveOperatorCap>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<ActiveOperatorCap, 0x1::option::Option<0x2::object::ID>>(arg0, v0) = arg1;
        } else {
            0x2::dynamic_field::add<ActiveOperatorCap, 0x1::option::Option<0x2::object::ID>>(arg0, v0, arg1);
        };
    }

    public fun set_arbiter_pubkey(arg0: &AdminCap, arg1: &mut RefundConfig, arg2: vector<u8>) {
        assert_version(arg1);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 9);
        assert!(!is_arbiter_pubkey_revoked(arg1, &arg2), 28);
        arg1.arbiter_pubkey = arg2;
    }

    fun set_version_raw(arg0: &mut 0x2::object::UID, arg1: u64) {
        let v0 = PackageVersionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PackageVersionKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<PackageVersionKey, u64>(arg0, v0) = arg1;
        } else {
            0x2::dynamic_field::add<PackageVersionKey, u64>(arg0, v0, arg1);
        };
    }

    fun share_new_vault<T0>(arg0: RefundVault<T0>, arg1: u64) : 0x2::object::ID {
        let v0 = 0x2::object::id<RefundVault<T0>>(&arg0);
        let v1 = VaultOpened{
            vault         : v0,
            payment_key   : arg0.payment_key,
            refund_to     : arg0.refund_to,
            recipient     : arg0.recipient,
            amount        : arg1,
            decide_by_ms  : arg0.decide_by_ms,
            release_at_ms : arg0.release_at_ms,
            coin_type     : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<VaultOpened>(v1);
        0x2::transfer::share_object<RefundVault<T0>>(arg0);
        v0
    }

    public fun state<T0>(arg0: &RefundVault<T0>) : u8 {
        arg0.state
    }

    public fun state_authorized() : u8 {
        0
    }

    public fun state_refunded() : u8 {
        1
    }

    public fun state_released() : u8 {
        2
    }

    public fun transfer_admin_cap(arg0: AdminCap, arg1: address) {
        assert!(arg1 != @0x0, 31);
        0x2::transfer::transfer<AdminCap>(arg0, arg1);
    }

    public fun transfer_operator_cap(arg0: RefundOperatorCap, arg1: address) {
        assert!(arg1 != @0x0, 30);
        0x2::transfer::transfer<RefundOperatorCap>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

