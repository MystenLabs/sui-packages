module 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::squid_ole {
    struct SquidOleConnector has drop {
        dummy_field: bool,
    }

    struct BTC has drop {
        dummy_field: bool,
    }

    struct ETH_GWEI has drop {
        dummy_field: bool,
    }

    struct SOL has drop {
        dummy_field: bool,
    }

    struct ZEC has drop {
        dummy_field: bool,
    }

    struct XMR has drop {
        dummy_field: bool,
    }

    struct XmrGroth16PvkKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ZecOrchardGroth16PvkKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SlotCommitment has copy, drop, store {
        nonce_r: vector<u8>,
        walrus_blob_id: vector<u8>,
    }

    struct SquidSigner has key {
        id: 0x2::object::UID,
        owner: address,
        agent_signer_id: 0x1::option::Option<0x2::object::ID>,
        chain: u8,
        radix: u8,
        pubkey: vector<u8>,
        paused: bool,
        max_approvals: u64,
        approval_count: u64,
        per_tx_limit: u128,
        window_limit: u128,
        window_ms: u64,
        window_start_ms: u64,
        window_spent: u128,
        max_fee: u128,
        cooldown_ms: u64,
        last_approval_ms: u64,
        eth_chain_id: u64,
        allow_eth_calldata: bool,
        enforce_allowlist: bool,
        allowed_recipients: 0x2::vec_set::VecSet<vector<u8>>,
        slots: 0x2::table::Table<u64, SlotCommitment>,
        approved: 0x2::table::Table<u64, vector<u8>>,
    }

    struct SignerAdminCap has store, key {
        id: 0x2::object::UID,
        signer_id: 0x2::object::ID,
    }

    struct SignerCreated has copy, drop {
        signer_id: 0x2::object::ID,
        owner: address,
        agent_signer_id: 0x1::option::Option<0x2::object::ID>,
        chain: u8,
        radix: u8,
        pubkey: vector<u8>,
        max_approvals: u64,
    }

    struct SlotRegistered has copy, drop {
        signer_id: 0x2::object::ID,
        slot: u64,
        nonce_r: vector<u8>,
        walrus_blob_id: vector<u8>,
    }

    struct PolicyUpdated has copy, drop {
        signer_id: 0x2::object::ID,
        per_tx_limit: u128,
        window_limit: u128,
        window_ms: u64,
        max_fee: u128,
        cooldown_ms: u64,
        enforce_allowlist: bool,
    }

    struct TxApproved has copy, drop {
        signer_id: 0x2::object::ID,
        slot: u64,
        chain: u8,
        approved_by: address,
        is_owner_override: bool,
        outflow_units: u128,
        challenge: vector<u8>,
        walrus_blob_id: vector<u8>,
    }

    public fun owner(arg0: &SquidSigner) : address {
        arg0.owner
    }

    public fun add_allowed_recipient(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        assert_valid_recipient_len(arg0.chain, &arg2);
        if (!0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, &arg2)) {
            0x2::vec_set::insert<vector<u8>>(&mut arg0.allowed_recipients, arg2);
        };
    }

    public fun agent_signer_id(arg0: &SquidSigner) : 0x1::option::Option<0x2::object::ID> {
        arg0.agent_signer_id
    }

    public fun allow_eth_calldata(arg0: &SquidSigner) : bool {
        arg0.allow_eth_calldata
    }

    fun append_bytes(arg0: &mut vector<u8>, arg1: &vector<u8>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg1)) {
            0x1::vector::push_back<u8>(arg0, *0x1::vector::borrow<u8>(arg1, v0));
            v0 = v0 + 1;
        };
    }

    public fun approval_count(arg0: &SquidSigner) : u64 {
        arg0.approval_count
    }

    public fun approve_btc_taproot_multi_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: vector<u64>, arg5: u32, arg6: u32, arg7: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>, arg8: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcOutput>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 0, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        let v0 = 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>(&arg7);
        assert!(v0 > 0 && 0x1::vector::length<u64>(&arg4) == v0, 41);
        let v1 = validate_btc_tx_and_compute_outflow(arg0, &arg7, &arg8);
        assert!(v1 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v1 as u64), 33);
        enforce_and_record_limits(arg0, v1, 0x2::clock::timestamp_ms(arg9));
        let v2 = SquidOleConnector{dummy_field: false};
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u64>(&arg4, v3);
            assert_slot_approvable(arg0, v4);
            let v5 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::btc_bip341_tapsighash(arg5, arg6, &arg7, &arg8, (v3 as u32));
            let v6 = bip340_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, v4).nonce_r, &arg0.pubkey, &v5);
            let v7 = if (v3 == 0) {
                v1
            } else {
                0
            };
            record_approval(arg0, v4, v6, 0x2::tx_context::sender(arg10), false, v7);
            v3 = v3 + 1;
        };
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<BTC, SquidOleConnector>(v2, arg1, arg2, arg3, arg9, arg10)
    }

    public fun approve_btc_taproot_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: u32, arg6: u32, arg7: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>, arg8: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcOutput>, arg9: u32, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 0, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        let v0 = validate_btc_tx_and_compute_outflow(arg0, &arg7, &arg8);
        assert!(v0 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v0 as u64), 33);
        enforce_and_record_limits(arg0, v0, 0x2::clock::timestamp_ms(arg10));
        let v1 = SquidOleConnector{dummy_field: false};
        let v2 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::btc_bip341_tapsighash(arg5, arg6, &arg7, &arg8, arg9);
        let v3 = bip340_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg4).nonce_r, &arg0.pubkey, &v2);
        record_approval(arg0, arg4, v3, 0x2::tx_context::sender(arg11), false, v0);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<BTC, SquidOleConnector>(v1, arg1, arg2, arg3, arg10, arg11)
    }

    public fun approve_eth_eip1559_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: vector<u8>, arg11: u128, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 1, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(arg0.eth_chain_id > 0 && arg5 == arg0.eth_chain_id, 36);
        assert!(0x1::vector::length<u8>(&arg10) == 20, 27);
        if (arg0.enforce_allowlist) {
            assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, &arg10), 26);
        };
        if (!0x1::vector::is_empty<u8>(&arg12)) {
            assert!(arg0.allow_eth_calldata, 37);
        };
        assert!(arg9 > 0, 39);
        assert!(arg7 <= arg8, 38);
        assert!(arg0.max_fee > 0, 28);
        assert!(arg8 <= arg0.max_fee, 29);
        let v0 = (arg9 as u128) * arg8;
        assert!(v0 <= arg0.max_fee, 29);
        let v1 = arg11 + v0;
        assert!(v1 > 0, 34);
        let v2 = (v1 + 1000000000 - 1) / 1000000000;
        assert!(v2 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v2 as u64), 33);
        enforce_and_record_limits(arg0, v1, 0x2::clock::timestamp_ms(arg13));
        let v3 = SquidOleConnector{dummy_field: false};
        record_approval(arg0, arg4, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::eth_eip1559_sighash(arg5, arg6, arg7, arg8, arg9, &arg10, arg11, &arg12), 0x2::tx_context::sender(arg14), false, v1);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<ETH_GWEI, SquidOleConnector>(v3, arg1, arg2, arg3, arg13, arg14)
    }

    public fun approve_sol_durable_nonce_transfer_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 2, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 27);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 27);
        assert!(arg8 > 0, 34);
        if (arg0.enforce_allowlist) {
            assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, &arg6), 26);
        };
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == arg8, 33);
        enforce_and_record_limits(arg0, (arg8 as u128), 0x2::clock::timestamp_ms(arg9));
        let v0 = SquidOleConnector{dummy_field: false};
        let v1 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::build_sol_durable_nonce_transfer_message(&arg0.pubkey, &arg5, &arg6, &arg7, arg8);
        let v2 = ed25519_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg4).nonce_r, &arg0.pubkey, &v1);
        record_approval(arg0, arg4, v2, 0x2::tx_context::sender(arg10), false, (arg8 as u128));
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<SOL, SquidOleConnector>(v0, arg1, arg2, arg3, arg9, arg10)
    }

    public fun approve_sol_transfer_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 2, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 27);
        assert!(arg7 > 0, 34);
        if (arg0.enforce_allowlist) {
            assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, &arg5), 26);
        };
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == arg7, 33);
        enforce_and_record_limits(arg0, (arg7 as u128), 0x2::clock::timestamp_ms(arg8));
        let v0 = SquidOleConnector{dummy_field: false};
        let v1 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::build_sol_transfer_message(&arg0.pubkey, &arg5, &arg6, arg7);
        let v2 = ed25519_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg4).nonce_r, &arg0.pubkey, &v1);
        record_approval(arg0, arg4, v2, 0x2::tx_context::sender(arg9), false, (arg7 as u128));
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<SOL, SquidOleConnector>(v0, arg1, arg2, arg3, arg8, arg9)
    }

    public fun approve_xmr_clsag_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 4, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 14);
        let v0 = if (arg5 == arg4 + 1) {
            assert!(0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg5), 10);
            assert!(!0x2::table::contains<u64, vector<u8>>(&arg0.approved, arg5), 11);
            0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg5).nonce_r
        } else {
            assert!(arg5 == arg4, 44);
            zero_bytes_32()
        };
        let v1 = v0;
        assert!(arg0.max_fee > 0, 28);
        assert!((arg8 as u128) <= arg0.max_fee, 29);
        let v2 = (arg7 as u128) + (arg8 as u128);
        assert!(v2 > 0, 34);
        assert!(v2 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v2 as u64), 33);
        enforce_and_record_limits(arg0, v2, 0x2::clock::timestamp_ms(arg10));
        verify_xmr_groth16_if_configured(arg0, arg4, &arg6, &v1, arg9);
        let v3 = SquidOleConnector{dummy_field: false};
        record_approval(arg0, arg4, arg6, 0x2::tx_context::sender(arg11), false, v2);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<XMR, SquidOleConnector>(v3, arg1, arg2, arg3, arg10, arg11)
    }

    public fun approve_xmr_fcmpp_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 4, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 14);
        assert!(arg0.max_fee > 0, 28);
        assert!((arg7 as u128) <= arg0.max_fee, 29);
        let v0 = (arg6 as u128) + (arg7 as u128);
        assert!(v0 > 0, 34);
        assert!(v0 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v0 as u64), 33);
        enforce_and_record_limits(arg0, v0, 0x2::clock::timestamp_ms(arg9));
        let v1 = arg0.pubkey;
        verify_xmr_groth16_if_configured(arg0, arg4, &arg5, &v1, arg8);
        let v2 = SquidOleConnector{dummy_field: false};
        record_approval(arg0, arg4, arg5, 0x2::tx_context::sender(arg10), false, v0);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<XMR, SquidOleConnector>(v2, arg1, arg2, arg3, arg9, arg10)
    }

    public fun approve_zec_orchard_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>, arg8: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>, arg9: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::OrchardAction>, arg10: vector<u8>, arg11: u8, arg12: vector<u8>, arg13: vector<u8>, arg14: u32, arg15: u32, arg16: u32, arg17: u64, arg18: u64, arg19: vector<u8>, arg20: &0x2::clock::Clock, arg21: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 5, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(arg16 > 0, 43);
        assert!(!0x1::vector::is_empty<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::OrchardAction>(&arg9), 46);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 4);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 3);
        let v0 = false;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::OrchardAction>(&arg9)) {
            if (*0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::orchard_action_rk(0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::OrchardAction>(&arg9, v1)) == arg6) {
                v0 = true;
                break
            };
            v1 = v1 + 1;
        };
        assert!(v0, 47);
        if (arg0.enforce_allowlist) {
            let v2 = 0;
            while (v2 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>(&arg8)) {
                assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_output_script_pubkey(0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>(&arg8, v2))), 26);
                v2 = v2 + 1;
            };
        };
        assert!(arg0.max_fee > 0, 28);
        assert!((arg18 as u128) <= arg0.max_fee, 29);
        let v3 = (arg17 as u128) + (arg18 as u128);
        assert!(v3 > 0, 34);
        assert!(v3 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v3 as u64), 33);
        enforce_and_record_limits(arg0, v3, 0x2::clock::timestamp_ms(arg20));
        let v4 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_zip244_orchard_sighash(&arg7, &arg8, &arg9, &arg10, arg11, &arg12, &arg13, arg14, arg15, arg16);
        verify_zec_orchard_groth16_if_configured(arg0, &v4, &arg6, arg17, arg18, arg4, arg19);
        let v5 = SquidOleConnector{dummy_field: false};
        record_approval(arg0, arg4, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_redpallas_challenge(&arg5, &arg6, &v4), 0x2::tx_context::sender(arg21), false, v3);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<ZEC, SquidOleConnector>(v5, arg1, arg2, arg3, arg20, arg21)
    }

    public fun approve_zec_transparent_multi_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: vector<u64>, arg5: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>, arg6: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>, arg7: u32, arg8: u32, arg9: u32, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 3, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert!(arg9 > 0, 43);
        let v0 = 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>(&arg5);
        assert!(v0 > 0 && 0x1::vector::length<u64>(&arg4) == v0, 41);
        let v1 = validate_zec_tx_and_compute_outflow(arg0, &arg5, &arg6);
        assert!(v1 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v1 as u64), 33);
        enforce_and_record_limits(arg0, v1, 0x2::clock::timestamp_ms(arg10));
        let v2 = SquidOleConnector{dummy_field: false};
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u64>(&arg4, v3);
            assert_slot_approvable(arg0, v4);
            let v5 = if (v3 == 0) {
                v1
            } else {
                0
            };
            record_approval(arg0, v4, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_zip244_sighash(&arg5, &arg6, v3, arg7, arg8, arg9), 0x2::tx_context::sender(arg11), false, v5);
            v3 = v3 + 1;
        };
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<ZEC, SquidOleConnector>(v2, arg1, arg2, arg3, arg10, arg11)
    }

    public fun approve_zec_transparent_tx(arg0: &mut SquidSigner, arg1: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg3: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg4: u64, arg5: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>, arg6: vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>, arg7: u64, arg8: u32, arg9: u32, arg10: u32, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(arg0.chain == 3, 13);
        assert_agent_signer_bound(arg0, arg1);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg4);
        assert!(arg10 > 0, 43);
        let v0 = validate_zec_tx_and_compute_outflow(arg0, &arg5, &arg6);
        assert!(v0 <= 18446744073709551615, 40);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg3) == (v0 as u64), 33);
        enforce_and_record_limits(arg0, v0, 0x2::clock::timestamp_ms(arg11));
        let v1 = SquidOleConnector{dummy_field: false};
        record_approval(arg0, arg4, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_zip244_sighash(&arg5, &arg6, arg7, arg8, arg9, arg10), 0x2::tx_context::sender(arg12), false, v0);
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::authorize<ZEC, SquidOleConnector>(v1, arg1, arg2, arg3, arg11, arg12)
    }

    public fun approved_challenge(arg0: &SquidSigner, arg1: u64) : &vector<u8> {
        assert!(0x2::table::contains<u64, vector<u8>>(&arg0.approved, arg1), 12);
        0x2::table::borrow<u64, vector<u8>>(&arg0.approved, arg1)
    }

    fun assert_admin_cap(arg0: &SquidSigner, arg1: &SignerAdminCap) {
        assert!(arg1.signer_id == 0x2::object::id<SquidSigner>(arg0), 5);
    }

    fun assert_agent_signer_bound(arg0: &SquidSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner) {
        assert!(0x1::option::is_some<0x2::object::ID>(&arg0.agent_signer_id), 22);
        assert!(0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg1) == *0x1::option::borrow<0x2::object::ID>(&arg0.agent_signer_id), 23);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg1) == arg0.owner, 24);
    }

    fun assert_slot_approvable(arg0: &SquidSigner, arg1: u64) {
        assert!(0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg1), 10);
        assert!(!0x2::table::contains<u64, vector<u8>>(&arg0.approved, arg1), 11);
        if (arg0.max_approvals > 0) {
            assert!(arg0.approval_count < arg0.max_approvals, 8);
        };
    }

    fun assert_valid_chain(arg0: u8) {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg0 == 1) {
            true
        } else if (arg0 == 2) {
            true
        } else if (arg0 == 3) {
            true
        } else if (arg0 == 4) {
            true
        } else {
            arg0 == 5
        };
        assert!(v0, 1);
    }

    fun assert_valid_radix(arg0: u8) {
        assert!(arg0 == 4 || arg0 == 16, 2);
    }

    fun assert_valid_recipient_len(arg0: u8, arg1: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        if (arg0 == 1) {
            assert!(v0 == 20, 27);
        } else if (arg0 == 2 || arg0 == 4) {
            assert!(v0 == 32, 27);
        } else {
            assert!(v0 > 0 && v0 <= 64, 27);
        };
    }

    public fun bind_agent_signer(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg3: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSignerOwnerCap) {
        assert_admin_cap(arg0, arg1);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::has_access(arg2, arg3), 6);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg2) == arg0.owner, 24);
        arg0.agent_signer_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg2));
    }

    public fun bip340_challenge(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : vector<u8> {
        let v0 = 0x1::hash::sha2_256(b"BIP0340/challenge");
        let v1 = b"";
        let v2 = &mut v1;
        append_bytes(v2, &v0);
        let v3 = &mut v1;
        append_bytes(v3, &v0);
        let v4 = &mut v1;
        append_bytes(v4, arg0);
        let v5 = &mut v1;
        append_bytes(v5, arg1);
        let v6 = &mut v1;
        append_bytes(v6, arg2);
        0x1::hash::sha2_256(v1)
    }

    public fun build_inner_id(arg0: vector<u8>, arg1: u64, arg2: u16, arg3: u8, arg4: u8) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 21);
        let v0 = 0;
        while (v0 < 8) {
            0x1::vector::push_back<u8>(&mut arg0, ((arg1 >> ((v0 * 8) as u8) & 255) as u8));
            v0 = v0 + 1;
        };
        0x1::vector::push_back<u8>(&mut arg0, ((arg2 & 255) as u8));
        0x1::vector::push_back<u8>(&mut arg0, ((arg2 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(&mut arg0, arg3);
        0x1::vector::push_back<u8>(&mut arg0, arg4);
        arg0
    }

    public fun cap_signer_id(arg0: &SignerAdminCap) : 0x2::object::ID {
        arg0.signer_id
    }

    public fun chain(arg0: &SquidSigner) : u8 {
        arg0.chain
    }

    public fun chain_btc() : u8 {
        0
    }

    public fun chain_eth() : u8 {
        1
    }

    public fun chain_sol() : u8 {
        2
    }

    public fun chain_xmr() : u8 {
        4
    }

    public fun chain_zec() : u8 {
        3
    }

    public fun chain_zec_orchard() : u8 {
        5
    }

    public fun clear_xmr_groth16_pvk(arg0: &mut SquidSigner, arg1: &SignerAdminCap) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 4, 13);
        let v0 = XmrGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<XmrGroth16PvkKey>(&arg0.id, v0)) {
            let v1 = XmrGroth16PvkKey{dummy_field: false};
            0x2::dynamic_field::remove<XmrGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v1);
        };
    }

    public fun clear_zec_orchard_groth16_pvk(arg0: &mut SquidSigner, arg1: &SignerAdminCap) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 5, 13);
        let v0 = ZecOrchardGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ZecOrchardGroth16PvkKey>(&arg0.id, v0)) {
            let v1 = ZecOrchardGroth16PvkKey{dummy_field: false};
            0x2::dynamic_field::remove<ZecOrchardGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v1);
        };
    }

    public fun cooldown_ms(arg0: &SquidSigner) : u64 {
        arg0.cooldown_ms
    }

    public fun create_for_agent_signer(arg0: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSignerOwnerCap, arg2: u8, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : SignerAdminCap {
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::has_access(arg0, arg1), 6);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg0) == 0x2::tx_context::sender(arg6), 24);
        create_signer_internal(0x1::option::some<0x2::object::ID>(0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg0)), arg2, arg3, arg4, arg5, arg6)
    }

    fun create_signer_internal(arg0: 0x1::option::Option<0x2::object::ID>, arg1: u8, arg2: u8, arg3: vector<u8>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : SignerAdminCap {
        assert_valid_chain(arg1);
        assert_valid_radix(arg2);
        assert!(0x1::vector::length<u8>(&arg3) == expected_key_len(arg1), 3);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = SquidSigner{
            id                 : 0x2::object::new(arg5),
            owner              : v0,
            agent_signer_id    : arg0,
            chain              : arg1,
            radix              : arg2,
            pubkey             : arg3,
            paused             : false,
            max_approvals      : arg4,
            approval_count     : 0,
            per_tx_limit       : 0,
            window_limit       : 0,
            window_ms          : 0,
            window_start_ms    : 0,
            window_spent       : 0,
            max_fee            : 0,
            cooldown_ms        : 0,
            last_approval_ms   : 0,
            eth_chain_id       : 0,
            allow_eth_calldata : false,
            enforce_allowlist  : true,
            allowed_recipients : 0x2::vec_set::empty<vector<u8>>(),
            slots              : 0x2::table::new<u64, SlotCommitment>(arg5),
            approved           : 0x2::table::new<u64, vector<u8>>(arg5),
        };
        let v2 = 0x2::object::id<SquidSigner>(&v1);
        let v3 = SignerCreated{
            signer_id       : v2,
            owner           : v0,
            agent_signer_id : arg0,
            chain           : arg1,
            radix           : arg2,
            pubkey          : v1.pubkey,
            max_approvals   : arg4,
        };
        0x2::event::emit<SignerCreated>(v3);
        0x2::transfer::share_object<SquidSigner>(v1);
        SignerAdminCap{
            id        : 0x2::object::new(arg5),
            signer_id : v2,
        }
    }

    public fun create_standalone_signer(arg0: u8, arg1: u8, arg2: vector<u8>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : SignerAdminCap {
        create_signer_internal(0x1::option::none<0x2::object::ID>(), arg0, arg1, arg2, arg3, arg4)
    }

    public fun ed25519_challenge(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : vector<u8> {
        let v0 = b"";
        let v1 = &mut v0;
        append_bytes(v1, arg0);
        let v2 = &mut v0;
        append_bytes(v2, arg1);
        let v3 = &mut v0;
        append_bytes(v3, arg2);
        0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::sha512::sha512(&v0)
    }

    public fun enforce_allowlist(arg0: &SquidSigner) : bool {
        arg0.enforce_allowlist
    }

    fun enforce_and_record_limits(arg0: &mut SquidSigner, arg1: u128, arg2: u64) {
        if (arg0.per_tx_limit > 0) {
            assert!(arg1 <= arg0.per_tx_limit, 30);
        };
        if (arg0.cooldown_ms > 0 && arg0.last_approval_ms > 0) {
            assert!(arg2 >= arg0.last_approval_ms + arg0.cooldown_ms, 32);
        };
        if (arg0.window_limit > 0) {
            if (arg0.window_start_ms == 0 || arg2 >= arg0.window_start_ms + arg0.window_ms) {
                arg0.window_start_ms = arg2;
                arg0.window_spent = 0;
            };
            let v0 = arg0.window_spent + arg1;
            assert!(v0 <= arg0.window_limit, 31);
            arg0.window_spent = v0;
        };
        arg0.last_approval_ms = arg2;
    }

    public fun eth_chain_id(arg0: &SquidSigner) : u64 {
        arg0.eth_chain_id
    }

    fun expected_key_len(arg0: u8) : u64 {
        if (arg0 == 1 || arg0 == 3) {
            33
        } else {
            32
        }
    }

    public fun extract_chunk(arg0: &vector<u8>, arg1: u16, arg2: u8, arg3: bool) : u8 {
        let v0 = (arg1 as u64);
        if (!arg3) {
            assert!(0x1::vector::length<u8>(arg0) == 32, 14);
            if (arg2 == 4) {
                assert!(v0 < 128, 17);
                *0x1::vector::borrow<u8>(arg0, 31 - v0 / 4) >> ((v0 % 4 * 2) as u8) & 3
            } else {
                assert!(arg2 == 16, 2);
                assert!(v0 < 64, 17);
                *0x1::vector::borrow<u8>(arg0, 31 - v0 / 2) >> ((v0 % 2 * 4) as u8) & 15
            }
        } else {
            let v2 = 0x1::vector::length<u8>(arg0);
            assert!(v2 == 32 || v2 == 64, 14);
            if (arg2 == 4) {
                assert!(v0 < v2 * 4, 17);
                *0x1::vector::borrow<u8>(arg0, v0 / 4) >> ((v0 % 4 * 2) as u8) & 3
            } else {
                assert!(arg2 == 16, 2);
                assert!(v0 < v2 * 2, 17);
                *0x1::vector::borrow<u8>(arg0, v0 / 2) >> ((v0 % 2 * 4) as u8) & 15
            }
        }
    }

    public fun has_slot(arg0: &SquidSigner, arg1: u64) : bool {
        0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg1)
    }

    public fun has_xmr_groth16_pvk(arg0: &SquidSigner) : bool {
        let v0 = XmrGroth16PvkKey{dummy_field: false};
        0x2::dynamic_field::exists<XmrGroth16PvkKey>(&arg0.id, v0)
    }

    public fun has_zec_orchard_groth16_pvk(arg0: &SquidSigner) : bool {
        let v0 = ZecOrchardGroth16PvkKey{dummy_field: false};
        0x2::dynamic_field::exists<ZecOrchardGroth16PvkKey>(&arg0.id, v0)
    }

    public fun is_allowed_recipient(arg0: &SquidSigner, arg1: &vector<u8>) : bool {
        0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, arg1)
    }

    public fun is_approved(arg0: &SquidSigner, arg1: u64) : bool {
        0x2::table::contains<u64, vector<u8>>(&arg0.approved, arg1)
    }

    public fun is_paused(arg0: &SquidSigner) : bool {
        arg0.paused
    }

    public fun last_approval_ms(arg0: &SquidSigner) : u64 {
        arg0.last_approval_ms
    }

    public fun max_approvals(arg0: &SquidSigner) : u64 {
        arg0.max_approvals
    }

    public fun max_fee(arg0: &SquidSigner) : u128 {
        arg0.max_fee
    }

    public fun owner_approve_btc_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 0, 13);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        let v0 = bip340_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg2).nonce_r, &arg0.pubkey, &arg3);
        record_approval(arg0, arg2, v0, 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun owner_approve_eth_hash(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 1, 13);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 14);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        record_approval(arg0, arg2, arg3, 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun owner_approve_eth_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 1, 13);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        record_approval(arg0, arg2, 0x2::hash::keccak256(&arg3), 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun owner_approve_sol_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 2, 13);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        let v0 = ed25519_challenge(&0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg2).nonce_r, &arg0.pubkey, &arg3);
        record_approval(arg0, arg2, v0, 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun owner_approve_xmr_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 4, 13);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 14);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        record_approval(arg0, arg2, arg3, 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun owner_approve_zec_orchard_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 5, 13);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 4);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 3);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 14);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        record_approval(arg0, arg2, 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_redpallas_challenge(&arg3, &arg4, &arg5), 0x2::tx_context::sender(arg6), true, 0);
    }

    public fun owner_approve_zec_tx(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 3, 13);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 14);
        assert!(!arg0.paused, 7);
        assert_slot_approvable(arg0, arg2);
        record_approval(arg0, arg2, arg3, 0x2::tx_context::sender(arg4), true, 0);
    }

    public fun per_tx_limit(arg0: &SquidSigner) : u128 {
        arg0.per_tx_limit
    }

    public fun pubkey(arg0: &SquidSigner) : &vector<u8> {
        &arg0.pubkey
    }

    public fun radix(arg0: &SquidSigner) : u8 {
        arg0.radix
    }

    public fun radix_base16() : u8 {
        16
    }

    public fun radix_base4() : u8 {
        4
    }

    fun record_approval(arg0: &mut SquidSigner, arg1: u64, arg2: vector<u8>, arg3: address, arg4: bool, arg5: u128) {
        assert!(!0x2::table::contains<u64, vector<u8>>(&arg0.approved, arg1), 11);
        0x2::table::add<u64, vector<u8>>(&mut arg0.approved, arg1, arg2);
        arg0.approval_count = arg0.approval_count + 1;
        let v0 = TxApproved{
            signer_id         : 0x2::object::id<SquidSigner>(arg0),
            slot              : arg1,
            chain             : arg0.chain,
            approved_by       : arg3,
            is_owner_override : arg4,
            outflow_units     : arg5,
            challenge         : arg2,
            walrus_blob_id    : 0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg1).walrus_blob_id,
        };
        0x2::event::emit<TxApproved>(v0);
    }

    public fun register_slot(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: vector<u8>, arg4: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        register_slot_internal(arg0, arg2, arg3, arg4);
    }

    fun register_slot_internal(arg0: &mut SquidSigner, arg1: u64, arg2: vector<u8>, arg3: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == expected_key_len(arg0.chain), 4);
        assert!(!0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg1), 9);
        let v0 = SlotCommitment{
            nonce_r        : arg2,
            walrus_blob_id : arg3,
        };
        0x2::table::add<u64, SlotCommitment>(&mut arg0.slots, arg1, v0);
        let v1 = SlotRegistered{
            signer_id      : 0x2::object::id<SquidSigner>(arg0),
            slot           : arg1,
            nonce_r        : v0.nonce_r,
            walrus_blob_id : v0.walrus_blob_id,
        };
        0x2::event::emit<SlotRegistered>(v1);
    }

    public fun register_slots_batch(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u64>, arg3: vector<vector<u8>>, arg4: vector<vector<u8>>) {
        assert_admin_cap(arg0, arg1);
        let v0 = 0x1::vector::length<u64>(&arg2);
        assert!(v0 == 0x1::vector::length<vector<u8>>(&arg3) && v0 == 0x1::vector::length<vector<u8>>(&arg4), 20);
        let v1 = 0;
        while (v1 < v0) {
            register_slot_internal(arg0, *0x1::vector::borrow<u64>(&arg2, v1), *0x1::vector::borrow<vector<u8>>(&arg3, v1), *0x1::vector::borrow<vector<u8>>(&arg4, v1));
            v1 = v1 + 1;
        };
    }

    public fun remove_allowed_recipient(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        if (0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, &arg2)) {
            0x2::vec_set::remove<vector<u8>>(&mut arg0.allowed_recipients, &arg2);
        };
    }

    entry fun seal_approve_chunk(arg0: vector<u8>, arg1: &SquidSigner) {
        assert!(!arg1.paused, 7);
        assert!(0x1::vector::length<u8>(&arg0) == 44, 15);
        let v0 = 0x2::object::id<SquidSigner>(arg1);
        let v1 = 0x2::object::id_to_bytes(&v0);
        let v2 = 0;
        while (v2 < 32) {
            assert!(*0x1::vector::borrow<u8>(&arg0, v2) == *0x1::vector::borrow<u8>(&v1, v2), 16);
            v2 = v2 + 1;
        };
        let v3 = 0;
        let v4 = 0;
        while (v4 < 8) {
            v3 = v3 | (*0x1::vector::borrow<u8>(&arg0, 32 + v4) as u64) << ((v4 * 8) as u8);
            v4 = v4 + 1;
        };
        let v5 = *0x1::vector::borrow<u8>(&arg0, 42);
        assert!(*0x1::vector::borrow<u8>(&arg0, 43) == arg1.chain, 13);
        assert!(v5 < arg1.radix, 18);
        assert!(0x2::table::contains<u64, vector<u8>>(&arg1.approved, v3), 12);
        let v6 = if (arg1.chain == 2) {
            true
        } else if (arg1.chain == 4) {
            true
        } else {
            arg1.chain == 5
        };
        assert!(extract_chunk(0x2::table::borrow<u64, vector<u8>>(&arg1.approved, v3), (*0x1::vector::borrow<u8>(&arg0, 40) as u16) | (*0x1::vector::borrow<u8>(&arg0, 41) as u16) << 8, arg1.radix, v6) == v5, 19);
    }

    public fun set_enforce_allowlist(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: bool) {
        assert_admin_cap(arg0, arg1);
        arg0.enforce_allowlist = arg2;
        let v0 = PolicyUpdated{
            signer_id         : 0x2::object::id<SquidSigner>(arg0),
            per_tx_limit      : arg0.per_tx_limit,
            window_limit      : arg0.window_limit,
            window_ms         : arg0.window_ms,
            max_fee           : arg0.max_fee,
            cooldown_ms       : arg0.cooldown_ms,
            enforce_allowlist : arg2,
        };
        0x2::event::emit<PolicyUpdated>(v0);
    }

    public fun set_eth_policy(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64, arg3: bool) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 1, 13);
        assert!(arg2 > 0, 36);
        arg0.eth_chain_id = arg2;
        arg0.allow_eth_calldata = arg3;
    }

    public fun set_max_approvals(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u64) {
        assert_admin_cap(arg0, arg1);
        arg0.max_approvals = arg2;
    }

    public fun set_paused(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: bool) {
        assert_admin_cap(arg0, arg1);
        arg0.paused = arg2;
    }

    public fun set_spend_limits(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: u128, arg3: u128, arg4: u64, arg5: u128, arg6: u64) {
        assert_admin_cap(arg0, arg1);
        if (arg3 > 0) {
            assert!(arg4 > 0, 25);
        };
        if (arg2 > 0 && arg3 > 0) {
            assert!(arg2 <= arg3, 25);
        };
        arg0.per_tx_limit = arg2;
        arg0.window_limit = arg3;
        arg0.window_ms = arg4;
        arg0.max_fee = arg5;
        arg0.cooldown_ms = arg6;
        let v0 = PolicyUpdated{
            signer_id         : 0x2::object::id<SquidSigner>(arg0),
            per_tx_limit      : arg2,
            window_limit      : arg3,
            window_ms         : arg4,
            max_fee           : arg5,
            cooldown_ms       : arg6,
            enforce_allowlist : arg0.enforce_allowlist,
        };
        0x2::event::emit<PolicyUpdated>(v0);
    }

    public fun set_xmr_groth16_pvk(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 4, 13);
        let v0 = 0x2::groth16::bn254();
        store_xmr_groth16_pvk(arg0, 0x2::groth16::prepare_verifying_key(&v0, &arg2));
    }

    public fun set_xmr_groth16_pvk_from_parts(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 4, 13);
        store_xmr_groth16_pvk(arg0, 0x2::groth16::pvk_from_bytes(arg2, arg3, arg4, arg5));
    }

    public fun set_zec_orchard_groth16_pvk(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 5, 13);
        let v0 = 0x2::groth16::bn254();
        store_zec_orchard_groth16_pvk(arg0, 0x2::groth16::prepare_verifying_key(&v0, &arg2));
    }

    public fun set_zec_orchard_groth16_pvk_from_parts(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>) {
        assert_admin_cap(arg0, arg1);
        assert!(arg0.chain == 5, 13);
        store_zec_orchard_groth16_pvk(arg0, 0x2::groth16::pvk_from_bytes(arg2, arg3, arg4, arg5));
    }

    public fun slot_nonce_r(arg0: &SquidSigner, arg1: u64) : &vector<u8> {
        assert!(0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg1), 10);
        &0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg1).nonce_r
    }

    public fun slot_walrus_blob_id(arg0: &SquidSigner, arg1: u64) : &vector<u8> {
        assert!(0x2::table::contains<u64, SlotCommitment>(&arg0.slots, arg1), 10);
        &0x2::table::borrow<u64, SlotCommitment>(&arg0.slots, arg1).walrus_blob_id
    }

    fun store_xmr_groth16_pvk(arg0: &mut SquidSigner, arg1: 0x2::groth16::PreparedVerifyingKey) {
        let v0 = XmrGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<XmrGroth16PvkKey>(&arg0.id, v0)) {
            let v1 = XmrGroth16PvkKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<XmrGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v1) = arg1;
        } else {
            let v2 = XmrGroth16PvkKey{dummy_field: false};
            0x2::dynamic_field::add<XmrGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v2, arg1);
        };
    }

    fun store_zec_orchard_groth16_pvk(arg0: &mut SquidSigner, arg1: 0x2::groth16::PreparedVerifyingKey) {
        let v0 = ZecOrchardGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ZecOrchardGroth16PvkKey>(&arg0.id, v0)) {
            let v1 = ZecOrchardGroth16PvkKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<ZecOrchardGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v1) = arg1;
        } else {
            let v2 = ZecOrchardGroth16PvkKey{dummy_field: false};
            0x2::dynamic_field::add<ZecOrchardGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&mut arg0.id, v2, arg1);
        };
    }

    public fun sync_owner(arg0: &mut SquidSigner, arg1: &SignerAdminCap, arg2: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1);
        arg0.owner = 0x2::tx_context::sender(arg2);
    }

    public fun unbind_agent_signer(arg0: &mut SquidSigner, arg1: &SignerAdminCap) {
        assert_admin_cap(arg0, arg1);
        arg0.agent_signer_id = 0x1::option::none<0x2::object::ID>();
    }

    fun validate_btc_tx_and_compute_outflow(arg0: &SquidSigner, arg1: &vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>, arg2: &vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcOutput>) : u128 {
        assert!(arg0.max_fee > 0, 28);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>(arg1)) {
            v0 = v0 + (0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::btc_input_amount(0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcInput>(arg1, v1)) as u128);
            v1 = v1 + 1;
        };
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        while (v4 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcOutput>(arg2)) {
            let v5 = 0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::BtcOutput>(arg2, v4);
            let v6 = (0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::btc_output_amount(v5) as u128);
            let v7 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::btc_output_script_pubkey(v5);
            v2 = v2 + v6;
            if (*v7 != 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::p2tr_script_pubkey(&arg0.pubkey)) {
                if (arg0.enforce_allowlist) {
                    assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, v7), 26);
                };
                v3 = v3 + v6;
            };
            v4 = v4 + 1;
        };
        assert!(v0 >= v2, 35);
        let v8 = v0 - v2;
        assert!(v8 <= arg0.max_fee, 29);
        let v9 = v3 + v8;
        assert!(v9 > 0, 34);
        v9
    }

    fun validate_zec_tx_and_compute_outflow(arg0: &SquidSigner, arg1: &vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>, arg2: &vector<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>) : u128 {
        assert!(arg0.max_fee > 0, 28);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>(arg1)) {
            v0 = v0 + (0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_input_amount(0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecInput>(arg1, v1)) as u128);
            v1 = v1 + 1;
        };
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        while (v4 < 0x1::vector::length<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>(arg2)) {
            let v5 = 0x1::vector::borrow<0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::ZecOutput>(arg2, v4);
            let v6 = (0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_output_amount(v5) as u128);
            let v7 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_output_script_pubkey(v5);
            v2 = v2 + v6;
            if (*v7 != 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_p2pkh_script_pubkey_from_pubkey(&arg0.pubkey)) {
                if (arg0.enforce_allowlist) {
                    assert!(0x2::vec_set::contains<vector<u8>>(&arg0.allowed_recipients, v7), 26);
                };
                v3 = v3 + v6;
            };
            v4 = v4 + 1;
        };
        assert!(v0 >= v2, 42);
        let v8 = v0 - v2;
        assert!(v8 <= arg0.max_fee, 29);
        let v9 = v3 + v8;
        assert!(v9 > 0, 34);
        v9
    }

    fun verify_xmr_groth16_if_configured(arg0: &SquidSigner, arg1: u64, arg2: &vector<u8>, arg3: &vector<u8>, arg4: vector<u8>) {
        let v0 = XmrGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<XmrGroth16PvkKey>(&arg0.id, v0)) {
            assert!(!0x1::vector::is_empty<u8>(&arg4), 45);
            let v1 = XmrGroth16PvkKey{dummy_field: false};
            let v2 = 0x2::object::id<SquidSigner>(arg0);
            let v3 = 0x2::object::id_to_bytes(&v2);
            let v4 = 0x2::groth16::public_proof_inputs_from_bytes(0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::xmr_groth16_public_inputs(&v3, arg1, arg2, arg0.per_tx_limit, arg0.max_fee, arg3));
            let v5 = 0x2::groth16::proof_points_from_bytes(arg4);
            let v6 = 0x2::groth16::bn254();
            assert!(0x2::groth16::verify_groth16_proof(&v6, 0x2::dynamic_field::borrow<XmrGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&arg0.id, v1), &v4, &v5), 45);
        };
    }

    fun verify_zec_orchard_groth16_if_configured(arg0: &SquidSigner, arg1: &vector<u8>, arg2: &vector<u8>, arg3: u64, arg4: u64, arg5: u64, arg6: vector<u8>) {
        let v0 = ZecOrchardGroth16PvkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ZecOrchardGroth16PvkKey>(&arg0.id, v0)) {
            assert!(!0x1::vector::is_empty<u8>(&arg6), 45);
            let v1 = ZecOrchardGroth16PvkKey{dummy_field: false};
            let v2 = 0x2::groth16::public_proof_inputs_from_bytes(0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders::zec_orchard_groth16_public_inputs(arg1, arg2, arg3, arg4, arg5));
            let v3 = 0x2::groth16::proof_points_from_bytes(arg6);
            let v4 = 0x2::groth16::bn254();
            assert!(0x2::groth16::verify_groth16_proof(&v4, 0x2::dynamic_field::borrow<ZecOrchardGroth16PvkKey, 0x2::groth16::PreparedVerifyingKey>(&arg0.id, v1), &v2, &v3), 45);
        };
    }

    public fun window_limit(arg0: &SquidSigner) : u128 {
        arg0.window_limit
    }

    public fun window_ms(arg0: &SquidSigner) : u64 {
        arg0.window_ms
    }

    public fun window_spent(arg0: &SquidSigner) : u128 {
        arg0.window_spent
    }

    fun zero_bytes_32() : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 32) {
            0x1::vector::push_back<u8>(&mut v0, 0);
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

