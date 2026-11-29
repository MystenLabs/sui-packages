module 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::squid {
    struct SquidConnector has drop {
        dummy_field: bool,
    }

    struct BTC has drop {
        dummy_field: bool,
    }

    struct SOL has drop {
        dummy_field: bool,
    }

    struct SquidTicket has key {
        id: 0x2::object::UID,
        signer_id: 0x2::object::ID,
        owner: address,
        chain: u8,
        asset: 0x1::type_name::TypeName,
        amount: u64,
        agg_pubkey: vector<u8>,
        adaptor_point: vector<u8>,
        tx_sighash: vector<u8>,
        unlock_mode: u8,
        walrus_blob_id: vector<u8>,
        ciphertext_digest: vector<u8>,
        seal_id: vector<u8>,
        expires_at_ms: u64,
        status: u8,
        authorized_by: address,
        authorized_at_ms: u64,
        auth_tx_digest: vector<u8>,
        external_tx_hash: vector<u8>,
    }

    struct SquidTicketRegistered has copy, drop {
        ticket_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        owner: address,
        chain: u8,
        asset: 0x1::type_name::TypeName,
        amount: u64,
        agg_pubkey: vector<u8>,
        adaptor_point: vector<u8>,
        tx_sighash: vector<u8>,
        unlock_mode: u8,
        walrus_blob_id: vector<u8>,
        ciphertext_digest: vector<u8>,
        seal_id: vector<u8>,
        expires_at_ms: u64,
    }

    struct SquidTicketAuthorized has copy, drop {
        ticket_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        owner: address,
        authorized_by: address,
        chain: u8,
        asset: 0x1::type_name::TypeName,
        amount: u64,
        adaptor_point: vector<u8>,
        tx_sighash: vector<u8>,
        unlock_mode: u8,
        walrus_blob_id: vector<u8>,
        auth_tx_digest: vector<u8>,
        authorized_at_ms: u64,
    }

    struct SquidTicketSettled has copy, drop {
        ticket_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        settled_by: address,
        external_tx_hash: vector<u8>,
        settled_at_ms: u64,
    }

    struct SquidTicketRevoked has copy, drop {
        ticket_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        owner: address,
        revoked_at_ms: u64,
    }

    struct SquidEnvelopeUpdated has copy, drop {
        ticket_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        unlock_mode: u8,
        walrus_blob_id: vector<u8>,
        ciphertext_digest: vector<u8>,
    }

    public fun authorize_ticket<T0>(arg0: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningPolicy, arg2: 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::SigningRequest, arg3: &mut SquidTicket, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::is_connector<SquidConnector>(arg0), 35);
        assert!(arg3.signer_id == 0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg0), 43);
        assert!(arg3.owner == 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg0), 30);
        assert!(arg3.status == 0, 44);
        assert!(arg3.expires_at_ms == 0 || 0x2::clock::timestamp_ms(arg4) < arg3.expires_at_ms, 45);
        assert!(arg3.asset == 0x1::type_name::with_original_ids<T0>(), 32);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::signing_policy::amount(&arg2) == arg3.amount, 33);
        let v0 = 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::enforce_policy_only<T0>(arg0, arg1, arg2, 0x1::type_name::with_original_ids<SquidConnector>(), arg4, arg5);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        arg3.status = 1;
        arg3.authorized_by = 0x2::tx_context::sender(arg5);
        arg3.authorized_at_ms = v1;
        arg3.auth_tx_digest = v0;
        let v2 = SquidTicketAuthorized{
            ticket_id        : 0x2::object::id<SquidTicket>(arg3),
            signer_id        : arg3.signer_id,
            owner            : arg3.owner,
            authorized_by    : arg3.authorized_by,
            chain            : arg3.chain,
            asset            : arg3.asset,
            amount           : arg3.amount,
            adaptor_point    : arg3.adaptor_point,
            tx_sighash       : arg3.tx_sighash,
            unlock_mode      : arg3.unlock_mode,
            walrus_blob_id   : arg3.walrus_blob_id,
            auth_tx_digest   : arg3.auth_tx_digest,
            authorized_at_ms : v1,
        };
        0x2::event::emit<SquidTicketAuthorized>(v2);
        v0
    }

    public fun chain_bitcoin_taproot() : u8 {
        0
    }

    public fun chain_solana_ed25519() : u8 {
        1
    }

    public fun chain_sui_ed25519() : u8 {
        2
    }

    public fun compute_seal_id(arg0: 0x2::object::ID, arg1: vector<u8>, arg2: vector<u8>) : vector<u8> {
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, arg2);
        v0
    }

    public fun mark_settled(arg0: &mut SquidTicket, arg1: vector<u8>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.status == 1, 44);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(v0 == arg0.authorized_by || v0 == arg0.owner, 49);
        let v1 = 0x1::vector::length<u8>(&arg1);
        assert!(v1 == 32 || v1 == 64, 42);
        arg0.status = 2;
        arg0.external_tx_hash = arg1;
        let v2 = SquidTicketSettled{
            ticket_id        : 0x2::object::id<SquidTicket>(arg0),
            signer_id        : arg0.signer_id,
            settled_by       : v0,
            external_tx_hash : arg0.external_tx_hash,
            settled_at_ms    : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<SquidTicketSettled>(v2);
    }

    public fun register_ticket<T0>(arg0: &mut 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSignerOwnerCap, arg2: u8, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: u8, arg8: vector<u8>, arg9: vector<u8>, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::ensure_connector_pkg<SquidConnector>(arg0, arg1, arg11);
        assert!(arg3 > 0, 34);
        validate_chain_and_lengths(arg2, &arg4, &arg5, &arg6);
        validate_envelope(arg7, &arg8, &arg9);
        let v0 = 0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg0);
        let v1 = 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg0);
        let v2 = 0x1::type_name::with_original_ids<T0>();
        let v3 = SquidTicket{
            id                : 0x2::object::new(arg11),
            signer_id         : v0,
            owner             : v1,
            chain             : arg2,
            asset             : v2,
            amount            : arg3,
            agg_pubkey        : arg4,
            adaptor_point     : arg5,
            tx_sighash        : arg6,
            unlock_mode       : arg7,
            walrus_blob_id    : arg8,
            ciphertext_digest : arg9,
            seal_id           : compute_seal_id(v0, arg5, arg6),
            expires_at_ms     : arg10,
            status            : 0,
            authorized_by     : @0x0,
            authorized_at_ms  : 0,
            auth_tx_digest    : b"",
            external_tx_hash  : b"",
        };
        let v4 = 0x2::object::id<SquidTicket>(&v3);
        let v5 = SquidTicketRegistered{
            ticket_id         : v4,
            signer_id         : v0,
            owner             : v1,
            chain             : arg2,
            asset             : v2,
            amount            : arg3,
            agg_pubkey        : v3.agg_pubkey,
            adaptor_point     : v3.adaptor_point,
            tx_sighash        : v3.tx_sighash,
            unlock_mode       : arg7,
            walrus_blob_id    : v3.walrus_blob_id,
            ciphertext_digest : v3.ciphertext_digest,
            seal_id           : v3.seal_id,
            expires_at_ms     : arg10,
        };
        0x2::event::emit<SquidTicketRegistered>(v5);
        0x2::transfer::share_object<SquidTicket>(v3);
        v4
    }

    public fun revoke_ticket(arg0: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSignerOwnerCap, arg2: &mut SquidTicket, arg3: &0x2::clock::Clock) {
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::assert_owner_pkg(arg0, arg1);
        assert!(arg2.signer_id == 0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg0), 43);
        assert!(arg2.status == 0 || arg2.status == 1, 44);
        arg2.status = 3;
        let v0 = SquidTicketRevoked{
            ticket_id     : 0x2::object::id<SquidTicket>(arg2),
            signer_id     : arg2.signer_id,
            owner         : arg2.owner,
            revoked_at_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<SquidTicketRevoked>(v0);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg2: &SquidTicket, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::assert_version_pkg(arg1);
        assert!(0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::is_connector<SquidConnector>(arg1), 35);
        assert!(arg2.signer_id == 0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg1), 43);
        assert!(arg2.owner == 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg1), 30);
        assert!(arg2.unlock_mode == 0 || arg2.unlock_mode == 2, 47);
        assert!(arg2.status == 1, 46);
        assert!(arg2.expires_at_ms == 0 || 0x2::clock::timestamp_ms(arg3) < arg2.expires_at_ms, 45);
        assert!(arg0 == arg2.seal_id, 48);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(v0 == arg2.authorized_by || v0 == arg2.owner, 49);
    }

    public fun status_authorized() : u8 {
        1
    }

    public fun status_registered() : u8 {
        0
    }

    public fun status_revoked() : u8 {
        3
    }

    public fun status_settled() : u8 {
        2
    }

    public fun ticket_adaptor_point(arg0: &SquidTicket) : vector<u8> {
        arg0.adaptor_point
    }

    public fun ticket_agg_pubkey(arg0: &SquidTicket) : vector<u8> {
        arg0.agg_pubkey
    }

    public fun ticket_amount(arg0: &SquidTicket) : u64 {
        arg0.amount
    }

    public fun ticket_asset(arg0: &SquidTicket) : 0x1::type_name::TypeName {
        arg0.asset
    }

    public fun ticket_auth_tx_digest(arg0: &SquidTicket) : vector<u8> {
        arg0.auth_tx_digest
    }

    public fun ticket_authorized_at_ms(arg0: &SquidTicket) : u64 {
        arg0.authorized_at_ms
    }

    public fun ticket_authorized_by(arg0: &SquidTicket) : address {
        arg0.authorized_by
    }

    public fun ticket_chain(arg0: &SquidTicket) : u8 {
        arg0.chain
    }

    public fun ticket_ciphertext_digest(arg0: &SquidTicket) : vector<u8> {
        arg0.ciphertext_digest
    }

    public fun ticket_expires_at_ms(arg0: &SquidTicket) : u64 {
        arg0.expires_at_ms
    }

    public fun ticket_external_tx_hash(arg0: &SquidTicket) : vector<u8> {
        arg0.external_tx_hash
    }

    public fun ticket_owner(arg0: &SquidTicket) : address {
        arg0.owner
    }

    public fun ticket_seal_id(arg0: &SquidTicket) : vector<u8> {
        arg0.seal_id
    }

    public fun ticket_signer_id(arg0: &SquidTicket) : 0x2::object::ID {
        arg0.signer_id
    }

    public fun ticket_status(arg0: &SquidTicket) : u8 {
        arg0.status
    }

    public fun ticket_tx_sighash(arg0: &SquidTicket) : vector<u8> {
        arg0.tx_sighash
    }

    public fun ticket_unlock_mode(arg0: &SquidTicket) : u8 {
        arg0.unlock_mode
    }

    public fun ticket_walrus_blob_id(arg0: &SquidTicket) : vector<u8> {
        arg0.walrus_blob_id
    }

    public fun unlock_praxis_walrus() : u8 {
        1
    }

    public fun unlock_seal() : u8 {
        0
    }

    public fun unlock_xor_hybrid() : u8 {
        2
    }

    public fun update_envelope(arg0: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner, arg1: &0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSignerOwnerCap, arg2: &mut SquidTicket, arg3: u8, arg4: vector<u8>, arg5: vector<u8>) {
        0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::assert_owner_pkg(arg0, arg1);
        assert!(arg2.signer_id == 0x2::object::id<0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::AgentSigner>(arg0), 43);
        assert!(arg2.owner == 0x1110b5829a55bc12d301685d5011f0feedf32ef4532882140db08b82bd1cb93c::agent_signer::owner(arg0), 30);
        assert!(arg2.status == 0, 44);
        validate_envelope(arg3, &arg4, &arg5);
        arg2.unlock_mode = arg3;
        arg2.walrus_blob_id = arg4;
        arg2.ciphertext_digest = arg5;
        let v0 = SquidEnvelopeUpdated{
            ticket_id         : 0x2::object::id<SquidTicket>(arg2),
            signer_id         : arg2.signer_id,
            unlock_mode       : arg3,
            walrus_blob_id    : arg2.walrus_blob_id,
            ciphertext_digest : arg2.ciphertext_digest,
        };
        0x2::event::emit<SquidEnvelopeUpdated>(v0);
    }

    fun validate_chain_and_lengths(arg0: u8, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg3) == 32, 42);
        assert!(0x1::vector::length<u8>(arg1) == 32, 42);
        if (arg0 == 0) {
            assert!(0x1::vector::length<u8>(arg2) == 33, 42);
            let v0 = *0x1::vector::borrow<u8>(arg2, 0);
            assert!(v0 == 2 || v0 == 3, 42);
        } else {
            assert!(arg0 == 1 || arg0 == 2, 40);
            assert!(0x1::vector::length<u8>(arg2) == 32, 42);
        };
    }

    fun validate_envelope(arg0: u8, arg1: &vector<u8>, arg2: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg2) == 32, 42);
        if (arg0 == 0) {
            let v0 = 0x1::vector::length<u8>(arg1);
            assert!(v0 == 0 || v0 == 32, 42);
        } else {
            assert!(arg0 == 1 || arg0 == 2, 41);
            assert!(0x1::vector::length<u8>(arg1) == 32, 42);
        };
    }

    // decompiled from Move bytecode v7
}

