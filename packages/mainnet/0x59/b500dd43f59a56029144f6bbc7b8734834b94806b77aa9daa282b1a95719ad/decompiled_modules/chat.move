module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::chat {
    struct ChatPayment has drop {
        dummy_field: bool,
    }

    struct Statement has copy, drop {
        domain: vector<u8>,
        dm: 0x2::object::ID,
        sender_vault: 0x2::object::ID,
        nonce: u64,
        message_id: vector<u8>,
        ciphertext_hash: vector<u8>,
        kind: u8,
        price_minor: u64,
        amount_minor: u64,
        terms_version: u64,
    }

    struct MessageAccepted has copy, drop {
        dm: 0x2::object::ID,
        sender_vault: 0x2::object::ID,
        nonce: u64,
        message_id: vector<u8>,
        ciphertext_hash: vector<u8>,
        kind: u8,
        price_minor: u64,
        amount_minor: u64,
    }

    struct MessageRejected has copy, drop {
        dm: 0x2::object::ID,
        sender_vault: 0x2::object::ID,
        nonce: u64,
        message_id: vector<u8>,
        reason: u8,
    }

    fun admit(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: &Statement, arg5: &vector<u8>, arg6: &vector<u8>, arg7: &0x2::clock::Clock) : u8 {
        let v0 = check_sender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        if (v0 == 0) {
            0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::record_nonce(arg0, arg4.sender_vault, arg4.nonce);
        };
        v0
    }

    fun charge_reason(arg0: u8) : u8 {
        if (arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_charged()) {
            0
        } else if (arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_no_funds()) {
            19
        } else if (arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_zero_amount()) {
            15
        } else if (arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_wrong_vault() || arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_not_creator()) {
            17
        } else if (arg0 == 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::reason_no_rate()) {
            20
        } else {
            18
        }
    }

    fun check_creator(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &Statement) : u8 {
        if (arg1.sender_vault != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator(arg0)) {
            return 16
        };
        let v0 = if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::is_message_kind(arg1.kind)) {
            true
        } else if (arg1.price_minor != 0) {
            true
        } else {
            arg1.amount_minor != 0
        };
        if (v0) {
            return 8
        };
        0
    }

    fun check_creator_vault(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault) : u8 {
        if (0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1) != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator(arg0)) {
            return 17
        };
        0
    }

    fun check_message(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::Terms, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::Access, arg3: &Statement, arg4: bool) : u8 {
        let v0 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::fan(arg0);
        let v1 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator(arg0);
        if (arg3.sender_vault != v0 || !0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::is_message_kind(arg3.kind)) {
            return 16
        };
        if (0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::creator_vault(arg1) != v1) {
            return 9
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::accepting(arg1)) {
            return 10
        };
        if (0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::fan(arg2) != v0 || 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::creator(arg2) != v1) {
            return 11
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::open_to(arg1, 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::is_related(arg2))) {
            return 12
        };
        if (arg3.kind == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::image_kind() && !0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::images_enabled(arg1)) {
            return 13
        };
        if (arg3.price_minor != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::price_for(arg1, arg3.kind, 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::tier(arg2))) {
            return 14
        };
        if (arg3.amount_minor < arg3.price_minor) {
            return 15
        };
        if (arg3.amount_minor > arg3.price_minor) {
            return 23
        };
        if (arg4 != arg3.amount_minor > 0) {
            return 16
        };
        0
    }

    fun check_sender(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: &Statement, arg5: &vector<u8>, arg6: &vector<u8>, arg7: &0x2::clock::Clock) : u8 {
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::version_current(arg1)) {
            return 22
        };
        let v0 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::is_tip_kind(arg4.kind);
        let v1 = if (0x1::vector::length<u8>(arg6) != 64) {
            true
        } else if (0x1::vector::length<u8>(arg5) != 33) {
            true
        } else if (0x1::vector::length<u8>(&arg4.message_id) != 16) {
            true
        } else if (0x1::vector::length<u8>(&arg4.ciphertext_hash) != 32) {
            true
        } else {
            let v2 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::is_message_kind(arg4.kind) || v0;
            if (!v2) {
                true
            } else {
                v0 && arg4.price_minor != 0
            }
        };
        if (v1) {
            return 1
        };
        if (arg4.sender_vault != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator(arg0) && arg4.sender_vault != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::fan(arg0)) {
            return 2
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::is_open(arg0)) {
            return 3
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::members_current(arg0, arg1) || !0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::is_enrolled(arg1, arg4.sender_vault)) {
            return 4
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::can_sign(arg2, arg3, arg5, arg7)) {
            return 5
        };
        let v3 = 0x1::bcs::to_bytes<Statement>(arg4);
        if (!0x2::ecdsa_r1::secp256r1_verify(arg6, arg5, &v3, 1)) {
            return 6
        };
        let v4 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::last_nonce(arg0, arg4.sender_vault);
        if (arg4.nonce <= v4) {
            return 7
        };
        if (arg4.nonce - v4 > 65536) {
            return 21
        };
        0
    }

    fun check_tip(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::TipFloor, arg2: &Statement) : u8 {
        if (arg2.sender_vault != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::fan(arg0)) {
            return 8
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::is_tip_kind(arg2.kind)) {
            return 16
        };
        if (!0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::floor_valid(arg1) || 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::floor_creator_vault(arg1) != 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator(arg0)) {
            return 9
        };
        if (arg2.amount_minor < 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::min_tip(arg1, arg2.kind)) {
            return 15
        };
        0
    }

    public fun domain() : vector<u8> {
        b"hypetrek/messaging/v2"
    }

    fun finish(arg0: Statement, arg1: u8) : u8 {
        let Statement {
            domain          : _,
            dm              : v1,
            sender_vault    : v2,
            nonce           : v3,
            message_id      : v4,
            ciphertext_hash : v5,
            kind            : v6,
            price_minor     : v7,
            amount_minor    : v8,
            terms_version   : _,
        } = arg0;
        if (arg1 == 0) {
            let v10 = MessageAccepted{
                dm              : v1,
                sender_vault    : v2,
                nonce           : v3,
                message_id      : v4,
                ciphertext_hash : v5,
                kind            : v6,
                price_minor     : v7,
                amount_minor    : v8,
            };
            0x2::event::emit<MessageAccepted>(v10);
        } else {
            let v11 = MessageRejected{
                dm           : v1,
                sender_vault : v2,
                nonce        : v3,
                message_id   : v4,
                reason       : arg1,
            };
            0x2::event::emit<MessageRejected>(v11);
        };
        arg1
    }

    public fun max_nonce_step() : u64 {
        65536
    }

    fun new_statement(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: u8, arg6: u64, arg7: u64, arg8: u64) : Statement {
        Statement{
            domain          : b"hypetrek/messaging/v2",
            dm              : arg0,
            sender_vault    : arg1,
            nonce           : arg2,
            message_id      : arg3,
            ciphertext_hash : arg4,
            kind            : arg5,
            price_minor     : arg6,
            amount_minor    : arg7,
            terms_version   : arg8,
        }
    }

    fun pay<T0>(arg0: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::SessionAllowance, arg1: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg2: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg3: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg5: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg6: &0x2::accumulator::AccumulatorRoot, arg7: &Statement, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : u8 {
        let v0 = ChatPayment{dummy_field: false};
        let v1 = 0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::try_charge<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::USD, T0, ChatPayment>(arg0, v0, arg1, arg2, arg3, arg4, arg5, arg6, 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::money<0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::USD>(arg7.amount_minor), arg7.message_id, arg7.kind, arg8, arg9);
        charge_reason(0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::charge_reason(&v1))
    }

    public fun reason_accepted() : u8 {
        0
    }

    public fun reason_amount_above_price() : u8 {
        23
    }

    public fun reason_amount_too_low() : u8 {
        15
    }

    public fun reason_audience() : u8 {
        12
    }

    public fun reason_bad_format() : u8 {
        1
    }

    public fun reason_bad_signature() : u8 {
        6
    }

    public fun reason_closed() : u8 {
        3
    }

    public fun reason_creator_pays() : u8 {
        8
    }

    public fun reason_images_off() : u8 {
        13
    }

    public fun reason_no_allowance() : u8 {
        18
    }

    public fun reason_no_funds() : u8 {
        19
    }

    public fun reason_no_key() : u8 {
        5
    }

    public fun reason_no_rate() : u8 {
        20
    }

    public fun reason_nonce_too_far() : u8 {
        21
    }

    public fun reason_not_accepting() : u8 {
        10
    }

    public fun reason_not_member() : u8 {
        2
    }

    public fun reason_price_changed() : u8 {
        14
    }

    public fun reason_stale_member() : u8 {
        4
    }

    public fun reason_stale_nonce() : u8 {
        7
    }

    public fun reason_wrong_access() : u8 {
        11
    }

    public fun reason_wrong_function() : u8 {
        16
    }

    public fun reason_wrong_terms() : u8 {
        9
    }

    public fun reason_wrong_vault() : u8 {
        17
    }

    public fun reason_wrong_version() : u8 {
        22
    }

    public fun send_creator(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: u8, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : u8 {
        assert!(0x2::tx_context::sender(arg14) == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::relay(arg1), 1);
        let v0 = new_statement(0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0), 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg3), arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        let v1 = admit(arg0, arg1, arg2, arg3, &v0, &arg11, &arg12, arg13);
        if (v1 != 0) {
            return finish(v0, v1)
        };
        finish(v0, check_creator(arg0, &v0))
    }

    public fun send_free(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::Terms, arg4: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::Access, arg5: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: u8, arg10: u64, arg11: u64, arg12: u64, arg13: vector<u8>, arg14: vector<u8>, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : u8 {
        assert!(0x2::tx_context::sender(arg16) == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::relay(arg1), 1);
        let v0 = new_statement(0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0), 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg5), arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        let v1 = admit(arg0, arg1, arg2, arg5, &v0, &arg13, &arg14, arg15);
        if (v1 != 0) {
            return finish(v0, v1)
        };
        finish(v0, check_message(arg0, arg3, arg4, &v0, false))
    }

    public fun send_paid<T0>(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::Terms, arg4: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::Access, arg5: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::SessionAllowance, arg6: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg7: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg8: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg9: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg10: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg11: &0x2::accumulator::AccumulatorRoot, arg12: u64, arg13: vector<u8>, arg14: vector<u8>, arg15: u8, arg16: u64, arg17: u64, arg18: u64, arg19: vector<u8>, arg20: vector<u8>, arg21: &0x2::clock::Clock, arg22: &mut 0x2::tx_context::TxContext) : u8 {
        assert!(0x2::tx_context::sender(arg22) == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::relay(arg1), 1);
        let v0 = new_statement(0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0), 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg8), arg12, arg13, arg14, arg15, arg16, arg17, arg18);
        let v1 = admit(arg0, arg1, arg2, arg8, &v0, &arg19, &arg20, arg21);
        if (v1 != 0) {
            return finish(v0, v1)
        };
        let v2 = check_message(arg0, arg3, arg4, &v0, true);
        let v3 = v2;
        if (v2 == 0) {
            v3 = check_creator_vault(arg0, arg10);
        };
        if (v3 == 0) {
            v3 = pay<T0>(arg5, arg6, arg7, arg8, arg9, arg10, arg11, &v0, arg21, arg22);
        };
        finish(v0, v3)
    }

    public fun send_tip<T0>(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys::KeyRing, arg3: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms::TipFloor, arg4: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::session::SessionAllowance, arg5: &0x917c638abf4a84ae95edb94ce1f96b39f9a8702373ff95b9d4c58a174ce2a5f9::tips::TipFeePolicy, arg6: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::CurrencyRegistry, arg7: &mut 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg8: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg9: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg10: &0x2::accumulator::AccumulatorRoot, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: u8, arg15: u64, arg16: u64, arg17: u64, arg18: vector<u8>, arg19: vector<u8>, arg20: &0x2::clock::Clock, arg21: &mut 0x2::tx_context::TxContext) : u8 {
        assert!(0x2::tx_context::sender(arg21) == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::relay(arg1), 1);
        let v0 = new_statement(0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0), 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg7), arg11, arg12, arg13, arg14, arg15, arg16, arg17);
        let v1 = admit(arg0, arg1, arg2, arg7, &v0, &arg18, &arg19, arg20);
        if (v1 != 0) {
            return finish(v0, v1)
        };
        let v2 = check_tip(arg0, arg3, &v0);
        let v3 = v2;
        if (v2 == 0) {
            v3 = check_creator_vault(arg0, arg9);
        };
        if (v3 == 0) {
            v3 = pay<T0>(arg4, arg5, arg6, arg7, arg8, arg9, arg10, &v0, arg20, arg21);
        };
        finish(v0, v3)
    }

    public fun statement_bytes(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: u8, arg6: u64, arg7: u64, arg8: u64) : vector<u8> {
        let v0 = new_statement(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        0x1::bcs::to_bytes<Statement>(&v0)
    }

    // decompiled from Move bytecode v7
}

