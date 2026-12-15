module 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::verifier {
    struct PhoneWitness has drop {
        dummy_field: bool,
    }

    struct PhoneVerifier has key {
        id: 0x2::object::UID,
        version: u64,
        entries: vector<Ca3>,
        revoked: 0x2::table::Table<vector<u8>, Revocation>,
        registrars: 0x2::table::Table<u64, address>,
        last_ms: 0x2::table::Table<u64, u64>,
    }

    struct Ca3 has copy, drop, store {
        key: vector<u8>,
        subject: vector<u8>,
        not_before_ms: u64,
        not_after_ms: u64,
        pinned_ms: u64,
        unpinned_ms: u64,
        reason: 0x1::string::String,
    }

    struct Revocation has copy, drop, store {
        issuer: vector<u8>,
        serial: vector<u8>,
        reason: 0x1::string::String,
        at_ms: u64,
    }

    struct AdmissionKey has copy, drop, store {
        node: u64,
    }

    struct Admission has copy, drop, store {
        key: address,
        entry: u64,
        leaf: vector<u8>,
        avf: vector<u8>,
    }

    struct PhonePolicyKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PhonePolicy has copy, drop, store {
        min_security_version: u64,
        require_approved_rkp: bool,
        allowed_manufacturers: vector<vector<u8>>,
    }

    struct RevocationSyncMetaKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RevocationSyncMeta has copy, drop, store {
        last_synced_ms: u64,
        list_etag_hash: vector<u8>,
    }

    struct Ca3Pinned has copy, drop {
        entry: u64,
        key: vector<u8>,
        not_after_ms: u64,
        chain: vector<vector<u8>>,
    }

    struct Ca3Unpinned has copy, drop {
        entry: u64,
        reason: 0x1::string::String,
    }

    struct CertificateRevoked has copy, drop {
        issuer: vector<u8>,
        serial: vector<u8>,
        revoked: bool,
        reason: 0x1::string::String,
        by: address,
    }

    struct PhoneAdmitted has copy, drop {
        node: u64,
        key: address,
        entry: u64,
        until_ms: u64,
        security_version: u64,
        by: address,
    }

    struct PhoneCertificates has copy, drop {
        node: u64,
        key: address,
        leaf_issuer: vector<u8>,
        leaf_serial: vector<u8>,
        avf_issuer: vector<u8>,
        avf_serial: vector<u8>,
    }

    struct RegistrarSet has copy, drop {
        node: u64,
        registrar: address,
    }

    struct RegistrarCleared has copy, drop {
        node: u64,
    }

    struct MinVersionSet has copy, drop {
        min: u64,
    }

    struct PhonePolicySet has copy, drop {
        min_security_version: u64,
        require_approved_rkp: bool,
        allowed_manufacturers: vector<vector<u8>>,
    }

    struct RevocationSyncRecorded has copy, drop {
        last_synced_ms: u64,
        list_etag_hash: vector<u8>,
        by: address,
    }

    struct Min has store {
        value: u64,
    }

    struct ObjectMinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    public fun admit(arg0: &mut PhoneVerifier, arg1: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = is_operator(arg1, arg2, arg8, arg9, arg10);
        if (!v0) {
            assert!(0x2::table::contains<u64, address>(&arg0.registrars, arg2) && *0x2::table::borrow<u64, address>(&arg0.registrars, arg2) == 0x2::tx_context::sender(arg10), 20);
        };
        let v1 = register(arg0, arg7, arg1, arg2, arg3, arg4, arg5, arg6, arg9, arg10);
        let v2 = if (v0) {
            if (!v1) {
                0x2::table::contains<u64, address>(&arg0.registrars, arg2)
            } else {
                false
            }
        } else {
            false
        };
        if (v2) {
            0x2::table::remove<u64, address>(&mut arg0.registrars, arg2);
            let v3 = RegistrarCleared{node: arg2};
            0x2::event::emit_authenticated<RegistrarCleared>(v3);
        };
    }

    public fun admit_and_pair(arg0: &mut PhoneVerifier, arg1: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(is_operator(arg1, arg2, arg10, arg11, arg12), 20);
        assert!(0x1::vector::length<u8>(&arg7) == 32, 22);
        let v0 = pairing_message(arg1, arg2, &arg7);
        assert!(0x2::ed25519::ed25519_verify(&arg8, &arg3, &v0), 22);
        register(arg0, arg9, arg1, arg2, arg3, arg4, arg5, arg6, arg11, arg12);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_address(&arg7);
        if (0x2::table::contains<u64, address>(&arg0.registrars, arg2)) {
            *0x2::table::borrow_mut<u64, address>(&mut arg0.registrars, arg2) = v1;
        } else {
            0x2::table::add<u64, address>(&mut arg0.registrars, arg2, v1);
        };
        let v2 = RegistrarSet{
            node      : arg2,
            registrar : v1,
        };
        0x2::event::emit_authenticated<RegistrarSet>(v2);
    }

    fun assert_google_ca(arg0: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::Certificate) {
        let v0 = vector[b"Google LLC"];
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::organizations_of(arg0) == &v0, 15);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::ca(arg0) && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::key_cert_sign(arg0), 15);
    }

    fun assert_path_allows(arg0: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::Certificate, arg1: u64) {
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::path_len(arg0);
        assert!(0x1::option::is_none<u64>(&v0) || arg1 <= *0x1::option::borrow<u64>(&v0), 15);
    }

    fun assert_valid(arg0: u64, arg1: u64, arg2: u64) {
        assert!(arg1 <= arg0 && arg0 <= arg2, 7);
    }

    fun assert_version(arg0: &PhoneVerifier) {
        assert!(4 >= arg0.version, 1);
    }

    public(friend) fun check_min(arg0: &Min) {
        assert!(4 >= arg0.value, 1);
    }

    public fun clear_registrar(arg0: &mut PhoneVerifier, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(is_operator(arg1, arg2, arg3, arg4, arg5), 20);
        if (0x2::table::contains<u64, address>(&arg0.registrars, arg2)) {
            0x2::table::remove<u64, address>(&mut arg0.registrars, arg2);
        };
        let v0 = RegistrarCleared{node: arg2};
        0x2::event::emit_authenticated<RegistrarCleared>(v0);
    }

    public fun current() : u64 {
        4
    }

    public fun entry(arg0: &PhoneVerifier, arg1: u64) : Ca3 {
        *0x1::vector::borrow<Ca3>(&arg0.entries, arg1)
    }

    public fun entry_count(arg0: &PhoneVerifier) : u64 {
        0x1::vector::length<Ca3>(&arg0.entries)
    }

    public fun entry_key(arg0: &Ca3) : &vector<u8> {
        &arg0.key
    }

    public fun entry_not_after_ms(arg0: &Ca3) : u64 {
        arg0.not_after_ms
    }

    public fun entry_subject(arg0: &Ca3) : &vector<u8> {
        &arg0.subject
    }

    public fun entry_unpinned_ms(arg0: &Ca3) : u64 {
        arg0.unpinned_ms
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = PhoneVerifier{
            id         : 0x2::object::new(arg0),
            version    : 4,
            entries    : 0x1::vector::empty<Ca3>(),
            revoked    : 0x2::table::new<vector<u8>, Revocation>(arg0),
            registrars : 0x2::table::new<u64, address>(arg0),
            last_ms    : 0x2::table::new<u64, u64>(arg0),
        };
        0x2::transfer::share_object<PhoneVerifier>(v0);
    }

    fun is_apk(arg0: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg0) > 4) {
            if (*0x1::vector::borrow<u8>(arg0, 0) == 97) {
                if (*0x1::vector::borrow<u8>(arg0, 1) == 112) {
                    if (*0x1::vector::borrow<u8>(arg0, 2) == 107) {
                        *0x1::vector::borrow<u8>(arg0, 3) == 58
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    fun is_operator(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : bool {
        assert!(arg1 < 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_count(arg0), 19);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg0, arg1);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_operator(&v0)
    }

    public fun is_revoked(arg0: &PhoneVerifier, arg1: &vector<u8>, arg2: &vector<u8>) : bool {
        0x2::table::contains<vector<u8>, Revocation>(&arg0.revoked, revocation_key(arg1, arg2))
    }

    fun magnitude(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0;
        while (v0 + 1 < 0x1::vector::length<u8>(arg0) && *0x1::vector::borrow<u8>(arg0, v0) == 0) {
            v0 = v0 + 1;
        };
        let v1 = b"";
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg0) - v0) {
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(arg0, v0 + v2));
            v2 = v2 + 1;
        };
        v1
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut PhoneVerifier, arg1: T0) : bool {
        assert_version(arg0);
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun max_revocation_batch() : u64 {
        64
    }

    public fun measurements(arg0: &vector<u8>, arg1: &vector<u8>) : (vector<u8>, vector<u8>) {
        let v0 = *arg0;
        let v1 = b"";
        let v2 = 0;
        while (v2 < 64) {
            if (v2 < 16) {
                0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg1, v2));
            } else {
                0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(arg1, v2));
            };
            v2 = v2 + 1;
        };
        (v0, v1)
    }

    public fun min_value(arg0: &Min) : u64 {
        arg0.value
    }

    public fun min_version(arg0: &PhoneVerifier) : u64 {
        arg0.version
    }

    public(friend) fun new_min() : Min {
        Min{value: 4}
    }

    public fun pairing_message(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg1: u64, arg2: &vector<u8>) : vector<u8> {
        let v0 = b"reef-phone-registrar:v1";
        let v1 = 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, *arg2);
        v0
    }

    public fun phone_binding(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg1: u64, arg2: &vector<u8>) : vector<u8> {
        let v0 = b"reef-phone-enclave:v1";
        let v1 = 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, *arg2);
        let v2 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v2, 1);
        0x1::vector::append<u8>(&mut v2, 0x2::hash::blake2b256(&v0));
        v2
    }

    public fun phone_pcr2() : vector<u8> {
        x"726565662d70686f6e652d6174746573746174696f6e3a76310000000000000000000000000000000000000000000000"
    }

    public fun pin(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut PhoneVerifier, arg2: vector<vector<u8>>, arg3: &0x2::clock::Clock) : u64 {
        assert_version(arg1);
        assert!(0x1::vector::length<vector<u8>>(&arg2) == 5 && *0x1::vector::borrow<vector<u8>>(&arg2, 4) == x"30820222308201a8a00302010202110084a9d0297b0eb58ae7ff0e80de760605300a06082a8648ce3d0403033052311c301a06035504030c134b6579204174746573746174696f6e204341313110300e060355040b0c07416e64726f696431133011060355040a0c0a476f6f676c65204c4c43310b3009060355040613025553301e170d3235303731373232333231385a170d3335303731353232333231385a3052311c301a06035504030c134b6579204174746573746174696f6e204341313110300e060355040b0c07416e64726f696431133011060355040a0c0a476f6f676c65204c4c43310b30090603550406130255533076301006072a8648ce3d020106052b810400220362000423da23714edf3e5b050a3c72e8846ace078ea0ad1bf98b15f453d0cb08b2c3c110453909f6edeac1f9c8e031a848b941a829535c97e07c2719beceb416290d3079eee1f911cce6df803914d8a3577b34fdfd143e5ef36c9713c7ac70a8c211aba3423040300f0603551d130101ff040530030101ff300e0603551d0f0101ff040403020106301d0603551d0e041604145232bb2cfb46439bdcd681a90e6566e03441ea40300a06082a8648ce3d0403030368003065023044df8cf3bf1f0a91791d824bba74656a03fcb1ecea10e2e36da8a627c71146982f1c06953f522dd8e4569cf4514391e70231008a06cb118a447553a6aa46445889b5010e393a7ffacd46731798b91db387ff34950caef6f0050a3e84e005dcfa8b2646", 15);
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(0x1::vector::borrow<vector<u8>>(&arg2, 0));
        let v1 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(0x1::vector::borrow<vector<u8>>(&arg2, 1));
        let v2 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(0x1::vector::borrow<vector<u8>>(&arg2, 2));
        let v3 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(0x1::vector::borrow<vector<u8>>(&arg2, 3));
        let v4 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(0x1::vector::borrow<vector<u8>>(&arg2, 4));
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::p256(&v2), 15);
        verify_link(&v0, &v1);
        verify_link(&v1, &v2);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v0) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v1), 15);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v1) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v2), 15);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v2) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v3), 15);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v3) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v4), 15);
        assert_google_ca(&v2);
        assert_google_ca(&v3);
        assert_path_allows(&v2, 1);
        assert_path_allows(&v3, 2);
        let v5 = 0x2::clock::timestamp_ms(arg3);
        assert_valid(v5, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v3), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v3));
        assert_valid(v5, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v4), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4));
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v2) <= 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v2), 7);
        assert!(v5 <= 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v2), 7);
        let v6 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v2);
        let v7 = v6;
        if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v3) < v6) {
            v7 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v3);
        };
        if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4) < v7) {
            v7 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4);
        };
        let v8 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::signature::compressed(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::point(&v2));
        let v9 = 0;
        while (v9 < 0x1::vector::length<Ca3>(&arg1.entries)) {
            let v10 = 0x1::vector::borrow<Ca3>(&arg1.entries, v9);
            let v11 = v10.key == v8 && v10.unpinned_ms == 0;
            assert!(!v11, 16);
            v9 = v9 + 1;
        };
        let v12 = 0x1::vector::length<Ca3>(&arg1.entries);
        let v13 = Ca3{
            key           : v8,
            subject       : *0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v2),
            not_before_ms : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v2),
            not_after_ms  : v7,
            pinned_ms     : v5,
            unpinned_ms   : 0,
            reason        : 0x1::string::utf8(b""),
        };
        0x1::vector::push_back<Ca3>(&mut arg1.entries, v13);
        let v14 = Ca3Pinned{
            entry        : v12,
            key          : v8,
            not_after_ms : v7,
            chain        : arg2,
        };
        0x2::event::emit_authenticated<Ca3Pinned>(v14);
        v12
    }

    public fun policy(arg0: &PhoneVerifier) : PhonePolicy {
        let v0 = PhonePolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<PhonePolicyKey, PhonePolicy>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<PhonePolicyKey, PhonePolicy>(&arg0.id, v0)
        } else {
            PhonePolicy{min_security_version: 0, require_approved_rkp: false, allowed_manufacturers: vector[]}
        }
    }

    public fun policy_allowed_manufacturers(arg0: &PhonePolicy) : &vector<vector<u8>> {
        &arg0.allowed_manufacturers
    }

    public fun policy_min_security_version(arg0: &PhonePolicy) : u64 {
        arg0.min_security_version
    }

    public fun policy_require_approved_rkp(arg0: &PhonePolicy) : bool {
        arg0.require_approved_rkp
    }

    public(friend) fun raise_min(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 4, 23);
        arg1.value = arg2;
        let v0 = ObjectMinVersionSet{
            object : arg0,
            min    : arg2,
        };
        0x2::event::emit_authenticated<ObjectMinVersionSet>(v0);
    }

    public fun record_revocation_sync(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &mut PhoneVerifier, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg0, 0x2::tx_context::sender(arg4)), 17);
        assert!(0x1::vector::length<u8>(&arg2) <= 64, 31);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = RevocationSyncMeta{
            last_synced_ms : v0,
            list_etag_hash : arg2,
        };
        let v2 = RevocationSyncMetaKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RevocationSyncMetaKey>(&arg1.id, v2)) {
            *0x2::dynamic_field::borrow_mut<RevocationSyncMetaKey, RevocationSyncMeta>(&mut arg1.id, v2) = v1;
        } else {
            0x2::dynamic_field::add<RevocationSyncMetaKey, RevocationSyncMeta>(&mut arg1.id, v2, v1);
        };
        let v3 = RevocationSyncRecorded{
            last_synced_ms : v0,
            list_etag_hash : arg2,
            by             : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit_authenticated<RevocationSyncRecorded>(v3);
    }

    fun register(arg0: &mut PhoneVerifier, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u64, arg4: vector<u8>, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::clock::timestamp_ms(arg8);
        if (0x2::table::contains<u64, u64>(&arg0.last_ms, arg3)) {
            let v1 = 0x2::table::borrow_mut<u64, u64>(&mut arg0.last_ms, arg3);
            assert!(v0 >= *v1 + 60000, 21);
            *v1 = v0;
        } else {
            0x2::table::add<u64, u64>(&mut arg0.last_ms, arg3, v0);
        };
        assert!(arg5 < 0x1::vector::length<Ca3>(&arg0.entries), 2);
        let v2 = *0x1::vector::borrow<Ca3>(&arg0.entries, arg5);
        assert!(v2.unpinned_ms == 0, 3);
        let v3 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(&arg6);
        let v4 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::parse(&arg7);
        assert!(!0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::sha384(&v4), 4);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::signature::verify_compressed(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::signature(&v4), &v2.key, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::tbs(&v4)), 5);
        verify_link(&v3, &v4);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v3) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::subject(&v4), 6);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v4) == &v2.subject, 6);
        assert_valid(v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v3), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v3));
        assert_valid(v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_before_ms(&v4), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4));
        assert_valid(v0, v2.not_before_ms, v2.not_after_ms);
        let v5 = vector[b"AVF"];
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::organizations_of(&v4) == &v5, 8);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::ca(&v4) && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::key_cert_sign(&v4), 8);
        assert!(!0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::ca(&v3), 9);
        assert!(0x1::option::is_some<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::avf(&v3)), 10);
        let v6 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::parse(0x1::option::borrow<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::avf(&v3)));
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::is_vm_secure(&v6), 11);
        let v7 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::components(&v6);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::Component>(v7) == 1, 12);
        let v8 = 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::Component>(v7, 0);
        assert!(is_apk(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::name(v8)), 12);
        let v9 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::code_hash(v8);
        let v10 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::authority_hash(v8);
        assert!(0x1::vector::length<u8>(v9) == 32 && 0x1::vector::length<u8>(v10) == 64, 12);
        let v11 = revocation_key(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v3), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::serial(&v3));
        let v12 = revocation_key(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v4), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::serial(&v4));
        assert!(!0x2::table::contains<vector<u8>, Revocation>(&arg0.revoked, v11) && !0x2::table::contains<vector<u8>, Revocation>(&arg0.revoked, v12), 13);
        let v13 = policy(arg0);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::security_version(v8) >= v13.min_security_version, 26);
        let v14 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info::from_certificate(&arg7);
        if (v13.require_approved_rkp || !0x1::vector::is_empty<vector<u8>>(&v13.allowed_manufacturers)) {
            assert!(0x1::option::is_some<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info::RkpInfo>(&v14), 27);
            let v15 = 0x1::option::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info::RkpInfo>(&v14);
            if (v13.require_approved_rkp) {
                let v16 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info::rkp_status(v15);
                assert!(0x1::option::is_some<vector<u8>>(v16) && *0x1::option::borrow<vector<u8>>(v16) == b"APPROVED", 28);
            };
            if (!0x1::vector::is_empty<vector<u8>>(&v13.allowed_manufacturers)) {
                let v17 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info::manufacturer(v15);
                assert!(0x1::option::is_some<vector<u8>>(v17) && 0x1::vector::contains<vector<u8>>(&v13.allowed_manufacturers, 0x1::option::borrow<vector<u8>>(v17)), 29);
            };
        };
        let v18 = phone_binding(arg2, arg3, &arg4);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::challenge(&v6) == &v18, 14);
        let (v19, v20) = measurements(v9, v10);
        let v21 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v3);
        let v22 = v21;
        if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4) < v21) {
            v22 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::not_after_ms(&v4);
        };
        if (v2.not_after_ms < v22) {
            v22 = v2.not_after_ms;
        };
        let v23 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_address(&arg4);
        let v24 = PhoneWitness{dummy_field: false};
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::register_verified<PhoneWitness>(v24, arg1, arg2, arg3, arg4, v19, v20, x"726565662d70686f6e652d6174746573746174696f6e3a76310000000000000000000000000000000000000000000000", v22, arg8);
        let v25 = PhoneAdmitted{
            node             : arg3,
            key              : v23,
            entry            : arg5,
            until_ms         : v22,
            security_version : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::avf::security_version(v8),
            by               : 0x2::tx_context::sender(arg9),
        };
        0x2::event::emit<PhoneAdmitted>(v25);
        let v26 = PhoneCertificates{
            node        : arg3,
            key         : v23,
            leaf_issuer : *0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v3),
            leaf_serial : *0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::serial(&v3),
            avf_issuer  : *0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::issuer(&v4),
            avf_serial  : *0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::serial(&v4),
        };
        0x2::event::emit<PhoneCertificates>(v26);
        let v27 = AdmissionKey{node: arg3};
        let v28 = Admission{
            key   : v23,
            entry : arg5,
            leaf  : v11,
            avf   : v12,
        };
        if (0x2::dynamic_field::exists<AdmissionKey>(&arg0.id, v27)) {
            let v30 = 0x2::dynamic_field::borrow_mut<AdmissionKey, Admission>(&mut arg0.id, v27);
            *v30 = v28;
            v30.avf == v12
        } else {
            0x2::dynamic_field::add<AdmissionKey, Admission>(&mut arg0.id, v27, v28);
            false
        }
    }

    public fun registrar(arg0: &PhoneVerifier, arg1: u64) : 0x1::option::Option<address> {
        if (0x2::table::contains<u64, address>(&arg0.registrars, arg1)) {
            0x1::option::some<address>(*0x2::table::borrow<u64, address>(&arg0.registrars, arg1))
        } else {
            0x1::option::none<address>()
        }
    }

    public fun retire_revoked(arg0: &PhoneVerifier, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_version(arg0);
        let v0 = AdmissionKey{node: arg3};
        assert!(0x2::dynamic_field::exists<AdmissionKey>(&arg0.id, v0), 24);
        let v1 = *0x2::dynamic_field::borrow<AdmissionKey, Admission>(&arg0.id, v0);
        let v2 = if (0x1::vector::borrow<Ca3>(&arg0.entries, v1.entry).unpinned_ms != 0) {
            true
        } else if (0x2::table::contains<vector<u8>, Revocation>(&arg0.revoked, v1.leaf)) {
            true
        } else {
            0x2::table::contains<vector<u8>, Revocation>(&arg0.revoked, v1.avf)
        };
        assert!(v2, 25);
        let v3 = PhoneWitness{dummy_field: false};
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::retire_verified<PhoneWitness>(v3, arg1, arg2, arg3, v1.key, arg4);
    }

    public fun revocation_key(arg0: &vector<u8>, arg1: &vector<u8>) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<vector<u8>>(arg0);
        let v1 = magnitude(arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&v1));
        0x2::hash::blake2b256(&v0)
    }

    public fun revocation_sync_meta(arg0: &PhoneVerifier) : 0x1::option::Option<RevocationSyncMeta> {
        let v0 = RevocationSyncMetaKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<RevocationSyncMetaKey, RevocationSyncMeta>(&arg0.id, v0)) {
            0x1::option::some<RevocationSyncMeta>(*0x2::dynamic_field::borrow<RevocationSyncMetaKey, RevocationSyncMeta>(&arg0.id, v0))
        } else {
            0x1::option::none<RevocationSyncMeta>()
        }
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut PhoneVerifier, arg2: u64) {
        assert!(arg2 >= arg1.version && arg2 <= 4, 23);
        arg1.version = arg2;
        let v0 = MinVersionSet{min: arg2};
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public fun set_policy(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut PhoneVerifier, arg2: u64, arg3: bool, arg4: vector<vector<u8>>) {
        assert_version(arg1);
        assert!(0x1::vector::length<vector<u8>>(&arg4) <= 32, 31);
        let v0 = 0;
        while (v0 < 0x1::vector::length<vector<u8>>(&arg4)) {
            let v1 = 0x1::vector::borrow<vector<u8>>(&arg4, v0);
            assert!(0x1::vector::length<u8>(v1) > 0 && 0x1::vector::length<u8>(v1) <= 64, 31);
            let v2 = v0 + 1;
            while (v2 < 0x1::vector::length<vector<u8>>(&arg4)) {
                assert!(v1 != 0x1::vector::borrow<vector<u8>>(&arg4, v2), 31);
                v2 = v2 + 1;
            };
            v0 = v0 + 1;
        };
        let v3 = PhonePolicy{
            min_security_version  : arg2,
            require_approved_rkp  : arg3,
            allowed_manufacturers : arg4,
        };
        let v4 = PhonePolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PhonePolicyKey>(&arg1.id, v4)) {
            *0x2::dynamic_field::borrow_mut<PhonePolicyKey, PhonePolicy>(&mut arg1.id, v4) = v3;
        } else {
            0x2::dynamic_field::add<PhonePolicyKey, PhonePolicy>(&mut arg1.id, v4, v3);
        };
        let v5 = PhonePolicySet{
            min_security_version  : arg2,
            require_approved_rkp  : arg3,
            allowed_manufacturers : arg4,
        };
        0x2::event::emit_authenticated<PhonePolicySet>(v5);
    }

    public fun set_revoked(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &mut PhoneVerifier, arg2: vector<u8>, arg3: vector<u8>, arg4: bool, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg0, 0x2::tx_context::sender(arg7)), 17);
        assert!(0x1::string::length(&arg5) <= 500, 18);
        let v0 = magnitude(&arg3);
        let v1 = revocation_key(&arg2, &v0);
        if (arg4 && !0x2::table::contains<vector<u8>, Revocation>(&arg1.revoked, v1)) {
            let v2 = Revocation{
                issuer : arg2,
                serial : v0,
                reason : arg5,
                at_ms  : 0x2::clock::timestamp_ms(arg6),
            };
            0x2::table::add<vector<u8>, Revocation>(&mut arg1.revoked, v1, v2);
        } else if (!arg4 && 0x2::table::contains<vector<u8>, Revocation>(&arg1.revoked, v1)) {
            0x2::table::remove<vector<u8>, Revocation>(&mut arg1.revoked, v1);
        };
        let v3 = CertificateRevoked{
            issuer  : arg2,
            serial  : v0,
            revoked : arg4,
            reason  : arg5,
            by      : 0x2::tx_context::sender(arg7),
        };
        0x2::event::emit_authenticated<CertificateRevoked>(v3);
    }

    public fun set_revoked_batch(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &mut PhoneVerifier, arg2: vector<vector<u8>>, arg3: vector<vector<u8>>, arg4: vector<bool>, arg5: vector<0x1::string::String>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg0, 0x2::tx_context::sender(arg7)), 17);
        let v0 = 0x1::vector::length<vector<u8>>(&arg2);
        let v1 = if (v0 > 0) {
            if (v0 <= 64) {
                if (0x1::vector::length<vector<u8>>(&arg3) == v0) {
                    if (0x1::vector::length<bool>(&arg4) == v0) {
                        0x1::vector::length<0x1::string::String>(&arg5) == v0
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 30);
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<vector<u8>>(&arg2, v2);
            let v4 = magnitude(0x1::vector::borrow<vector<u8>>(&arg3, v2));
            let v5 = *0x1::vector::borrow<bool>(&arg4, v2);
            let v6 = *0x1::vector::borrow<0x1::string::String>(&arg5, v2);
            assert!(0x1::string::length(&v6) <= 500, 18);
            let v7 = revocation_key(&v3, &v4);
            if (v5 && !0x2::table::contains<vector<u8>, Revocation>(&arg1.revoked, v7)) {
                let v8 = Revocation{
                    issuer : v3,
                    serial : v4,
                    reason : v6,
                    at_ms  : 0x2::clock::timestamp_ms(arg6),
                };
                0x2::table::add<vector<u8>, Revocation>(&mut arg1.revoked, v7, v8);
            } else if (!v5 && 0x2::table::contains<vector<u8>, Revocation>(&arg1.revoked, v7)) {
                0x2::table::remove<vector<u8>, Revocation>(&mut arg1.revoked, v7);
            };
            let v9 = CertificateRevoked{
                issuer  : v3,
                serial  : v4,
                revoked : v5,
                reason  : v6,
                by      : 0x2::tx_context::sender(arg7),
            };
            0x2::event::emit_authenticated<CertificateRevoked>(v9);
            v2 = v2 + 1;
        };
    }

    public fun sync_meta_last_synced_ms(arg0: &RevocationSyncMeta) : u64 {
        arg0.last_synced_ms
    }

    public fun sync_meta_list_etag_hash(arg0: &RevocationSyncMeta) : &vector<u8> {
        &arg0.list_etag_hash
    }

    public fun unpin(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut PhoneVerifier, arg2: u64, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        assert_version(arg1);
        assert!(arg2 < 0x1::vector::length<Ca3>(&arg1.entries), 2);
        assert!(0x1::string::length(&arg3) <= 500, 18);
        let v0 = 0x1::vector::borrow_mut<Ca3>(&mut arg1.entries, arg2);
        assert!(v0.unpinned_ms == 0, 3);
        v0.unpinned_ms = 0x2::clock::timestamp_ms(arg4);
        v0.reason = arg3;
        let v1 = Ca3Unpinned{
            entry  : arg2,
            reason : arg3,
        };
        0x2::event::emit_authenticated<Ca3Unpinned>(v1);
    }

    fun verify_link(arg0: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::Certificate, arg1: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::Certificate) {
        assert!(!0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::sha384(arg0) && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::p256(arg1), 4);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::signature::verify(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::signature(arg0), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::point(arg1), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate::tbs(arg0)), 5);
    }

    // decompiled from Move bytecode v7
}

