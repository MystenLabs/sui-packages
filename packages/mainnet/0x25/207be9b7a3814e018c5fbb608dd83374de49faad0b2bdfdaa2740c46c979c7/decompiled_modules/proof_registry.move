module 0x25207be9b7a3814e018c5fbb608dd83374de49faad0b2bdfdaa2740c46c979c7::proof_registry {
    struct AgentProof has store, key {
        id: 0x2::object::UID,
        artifact_sha256: vector<u8>,
        checkpoint_sha256: vector<u8>,
        weights_hash: 0x1::string::String,
        walrus_blob_id: 0x1::string::String,
        schema_version: 0x1::string::String,
        publisher: address,
        created_at_ms: u64,
    }

    struct ProofAnchored has copy, drop {
        proof_id: 0x2::object::ID,
        artifact_sha256: vector<u8>,
        checkpoint_sha256: vector<u8>,
        weights_hash: 0x1::string::String,
        walrus_blob_id: 0x1::string::String,
        schema_version: 0x1::string::String,
        publisher: address,
        created_at_ms: u64,
    }

    public fun anchor_proof(arg0: vector<u8>, arg1: vector<u8>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 0);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 0);
        assert!(!0x1::string::is_empty(&arg3), 1);
        assert!(!0x1::string::is_empty(&arg4), 2);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = AgentProof{
            id                : 0x2::object::new(arg6),
            artifact_sha256   : arg0,
            checkpoint_sha256 : arg1,
            weights_hash      : arg2,
            walrus_blob_id    : arg3,
            schema_version    : arg4,
            publisher         : v0,
            created_at_ms     : arg5,
        };
        let v2 = ProofAnchored{
            proof_id          : 0x2::object::id<AgentProof>(&v1),
            artifact_sha256   : v1.artifact_sha256,
            checkpoint_sha256 : v1.checkpoint_sha256,
            weights_hash      : v1.weights_hash,
            walrus_blob_id    : v1.walrus_blob_id,
            schema_version    : v1.schema_version,
            publisher         : v0,
            created_at_ms     : arg5,
        };
        0x2::event::emit<ProofAnchored>(v2);
        0x2::transfer::freeze_object<AgentProof>(v1);
    }

    // decompiled from Move bytecode v7
}

