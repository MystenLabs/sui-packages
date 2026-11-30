module 0x82ffb3f8b1bb24e25d3611b9b8c8778b548fb38b123e714629031f18e34cab9e::recording_master_access {
    struct RecordingMasterGrant has copy, drop, store {
        terms: vector<u8>,
        policy_version: u64,
    }

    struct RecordingMasterGrantKey<phantom T0> has copy, drop, store {
        pos0: u256,
    }

    struct RecordingMasterGrantedEvent<phantom T0> has copy, drop {
        recording_id: 0x2::object::ID,
        master_blob_id: u256,
        policy_id: 0x2::object::ID,
        policy_version: u64,
        terms: vector<u8>,
    }

    struct RecordingMasterGrantRevokedEvent<phantom T0> has copy, drop {
        recording_id: 0x2::object::ID,
        master_blob_id: u256,
    }

    struct RecordingMasterGrantConsumedEvent<phantom T0> has copy, drop {
        recording_id: 0x2::object::ID,
        master_blob_id: u256,
    }

    public fun consume<T0>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: u256) : RecordingMasterGrant {
        let v0 = RecordingMasterGrantKey<T0>{pos0: arg2};
        let v1 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        assert!(0x2::dynamic_field::exists<RecordingMasterGrantKey<T0>>(v1, v0), 4);
        let v2 = 0x2::dynamic_field::remove<RecordingMasterGrantKey<T0>, RecordingMasterGrant>(v1, v0);
        let v3 = RecordingMasterGrantConsumedEvent<T0>{
            recording_id   : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            master_blob_id : arg2,
        };
        0x2::event::emit<RecordingMasterGrantConsumedEvent<T0>>(v3);
        v2
    }

    fun ed25519_address(arg0: vector<u8>) : address {
        0x1::vector::insert<u8>(&mut arg0, 0, 0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&arg0))
    }

    public fun grant<T0: drop>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: &0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::EnclavePolicy<T0>, arg3: u256, arg4: vector<u8>) {
        assert!(0x6b0e9543a22fa8a95275c3e2f0eb4dd34faad7a9893534c62d810722ecec7a3c::recording_master::has_master(arg0, arg3), 2);
        assert!(0x1::vector::length<u8>(&arg4) <= 64, 3);
        let v0 = 0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::version<T0>(arg2);
        let v1 = RecordingMasterGrant{
            terms          : arg4,
            policy_version : v0,
        };
        let v2 = RecordingMasterGrantKey<T0>{pos0: arg3};
        let v3 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        if (0x2::dynamic_field::exists<RecordingMasterGrantKey<T0>>(v3, v2)) {
            let v4 = 0x2::dynamic_field::borrow_mut<RecordingMasterGrantKey<T0>, RecordingMasterGrant>(v3, v2);
            if (*v4 == v1) {
                return
            };
            *v4 = v1;
        } else {
            0x2::dynamic_field::add<RecordingMasterGrantKey<T0>, RecordingMasterGrant>(v3, v2, v1);
        };
        let v5 = RecordingMasterGrantedEvent<T0>{
            recording_id   : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            master_blob_id : arg3,
            policy_id      : 0x2::object::id<0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::EnclavePolicy<T0>>(arg2),
            policy_version : v0,
            terms          : arg4,
        };
        0x2::event::emit<RecordingMasterGrantedEvent<T0>>(v5);
    }

    fun grant_of<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : &RecordingMasterGrant {
        assert!(has_grant<T0>(arg0, arg1), 4);
        let v0 = RecordingMasterGrantKey<T0>{pos0: arg1};
        0x2::dynamic_field::borrow<RecordingMasterGrantKey<T0>, RecordingMasterGrant>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    public fun grant_policy_version<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : u64 {
        grant_of<T0>(arg0, arg1).policy_version
    }

    public fun grant_terms<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : &vector<u8> {
        &grant_of<T0>(arg0, arg1).terms
    }

    public fun has_grant<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : bool {
        let v0 = RecordingMasterGrantKey<T0>{pos0: arg1};
        0x2::dynamic_field::exists<RecordingMasterGrantKey<T0>>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    fun master_of(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : u256 {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::peel_u256(&mut v0);
        let v3 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v3), 1);
        assert!(0x6b0e9543a22fa8a95275c3e2f0eb4dd34faad7a9893534c62d810722ecec7a3c::recording_master::has_master(arg1, v2), 2);
        v2
    }

    public fun max_terms_length() : u64 {
        64
    }

    public fun policy_version(arg0: &RecordingMasterGrant) : u64 {
        arg0.policy_version
    }

    public fun revoke<T0>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: u256) {
        let v0 = RecordingMasterGrantKey<T0>{pos0: arg2};
        let v1 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        if (!0x2::dynamic_field::exists<RecordingMasterGrantKey<T0>>(v1, v0)) {
            return
        };
        0x2::dynamic_field::remove<RecordingMasterGrantKey<T0>, RecordingMasterGrant>(v1, v0);
        let v2 = RecordingMasterGrantRevokedEvent<T0>{
            recording_id   : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            master_blob_id : arg2,
        };
        0x2::event::emit<RecordingMasterGrantRevokedEvent<T0>>(v2);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap) {
        assert!(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1), 9);
        master_of(arg0, arg1);
    }

    entry fun seal_approve_enclave<T0: drop>(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::EnclavePolicy<T0>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        let v0 = grant_of<T0>(arg1, master_of(arg0, arg1));
        assert!(v0.terms == arg4, 5);
        assert!(0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::version<T0>(arg2) == v0.policy_version, 6);
        assert!(0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::is_registered<T0>(arg2, arg3), 7);
        assert!(0x7914545ac251592310fd47fb3a70cdc2b30c233ca0e38b15b5494f30bb0df0ce::enclave::registered_version<T0>(arg2, arg3) == v0.policy_version, 7);
        assert!(0x2::tx_context::sender(arg5) == ed25519_address(arg3), 8);
    }

    public fun terms(arg0: &RecordingMasterGrant) : &vector<u8> {
        &arg0.terms
    }

    // decompiled from Move bytecode v7
}

