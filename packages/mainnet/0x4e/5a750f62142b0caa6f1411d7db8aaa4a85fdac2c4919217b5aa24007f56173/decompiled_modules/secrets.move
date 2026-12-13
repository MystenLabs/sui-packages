module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::secrets {
    struct SecretKey has copy, drop, store {
        name: 0x1::string::String,
    }

    struct VaultKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Vault has copy, drop, store {
        count: u64,
        seq: u64,
    }

    struct Secret has copy, drop, store {
        ciphertext: vector<u8>,
        identity: vector<u8>,
        version: u64,
        app: 0x1::string::String,
        hosts: vector<0x1::string::String>,
        methods: vector<0x1::string::String>,
        placement: u8,
        placement_name: 0x1::string::String,
        dev_ok: bool,
        updated_ms: u64,
        updated_by: address,
        owner_epoch: u64,
    }

    struct SecretSet has copy, drop {
        scope: u8,
        owner: 0x2::object::ID,
        name: 0x1::string::String,
        app: 0x1::string::String,
        version: u64,
        hosts: vector<0x1::string::String>,
        dev_ok: bool,
        by: address,
    }

    struct SecretRemoved has copy, drop {
        scope: u8,
        owner: 0x2::object::ID,
        name: 0x1::string::String,
        by: address,
    }

    fun remove(arg0: &mut 0x2::object::UID, arg1: u8, arg2: 0x2::object::ID, arg3: 0x1::string::String, arg4: address) {
        let v0 = SecretKey{name: arg3};
        assert!(0x2::dynamic_field::exists<SecretKey>(arg0, v0), 8);
        0x2::dynamic_field::remove<SecretKey, Secret>(arg0, v0);
        let v1 = VaultKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow_mut<VaultKey, Vault>(arg0, v1);
        v2.count = v2.count - 1;
        let v3 = SecretRemoved{
            scope : arg1,
            owner : arg2,
            name  : arg3,
            by    : arg4,
        };
        0x2::event::emit_authenticated<SecretRemoved>(v3);
    }

    public fun app(arg0: &Secret) : &0x1::string::String {
        &arg0.app
    }

    public fun account_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg1: &0x1::string::String) : Secret {
        let v0 = SecretKey{name: *arg1};
        *0x2::dynamic_field::borrow<SecretKey, Secret>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg0), v0)
    }

    public fun account_vault(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent) : Vault {
        vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg0))
    }

    public fun app_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg1: &0x1::string::String) : Secret {
        let v0 = SecretKey{name: *arg1};
        *0x2::dynamic_field::borrow<SecretKey, Secret>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid(arg0), v0)
    }

    public fun app_vault(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp) : Vault {
        vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid(arg0))
    }

    fun assert_agent_enclave(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg1: bool, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::assert_not_removed(arg0);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg2, v0, arg3), 9);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg2, v0);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg2, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v1));
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v2) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_intelligence(), 9);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg2, v0) || arg1 && 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_operator(&v2) == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::account(arg0), 9);
    }

    fun assert_app_slug(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= 2 && v1 <= 32, 5);
        assert!(is_lower(*0x1::vector::borrow<u8>(v0, 0)) && *0x1::vector::borrow<u8>(v0, v1 - 1) != 45, 5);
        let v2 = 1;
        while (v2 < v1) {
            let v3 = *0x1::vector::borrow<u8>(v0, v2);
            let v4 = if (is_lower(v3)) {
                true
            } else if (is_digit(v3)) {
                true
            } else {
                v3 == 45
            };
            assert!(v4, 5);
            v2 = v2 + 1;
        };
    }

    fun assert_current(arg0: &0x2::object::UID, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg1);
        assert!(v0 > 73 && v0 <= 73 + 48, 9);
        let v1 = b"";
        let v2 = 73;
        while (v2 < v0) {
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(arg1, v2));
            v2 = v2 + 1;
        };
        let v3 = 0x1::string::try_utf8(v1);
        assert!(0x1::option::is_some<0x1::string::String>(&v3), 9);
        let v4 = SecretKey{name: 0x1::option::destroy_some<0x1::string::String>(v3)};
        assert!(0x2::dynamic_field::exists<SecretKey>(arg0, v4), 9);
        let v5 = 0x2::dynamic_field::borrow<SecretKey, Secret>(arg0, v4);
        assert!(&v5.identity == arg1, 9);
        v5.dev_ok
    }

    fun assert_host(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= 4 && v1 <= 253, 5);
        let v2 = if (*0x1::vector::borrow<u8>(v0, 0) == 42) {
            assert!(*0x1::vector::borrow<u8>(v0, 1) == 46, 5);
            2
        } else {
            0
        };
        let v3 = v2;
        let v4 = 0;
        let v5 = v2;
        let v6 = true;
        while (v3 <= v1) {
            if (v3 == v1 || *0x1::vector::borrow<u8>(v0, v3) == 46) {
                assert!(v3 > v5 && v3 - v5 <= 63, 5);
                assert!(*0x1::vector::borrow<u8>(v0, v5) != 45 && *0x1::vector::borrow<u8>(v0, v3 - 1) != 45, 5);
                if (v3 < v1) {
                    v4 = v4 + 1;
                    v5 = v3 + 1;
                    v6 = true;
                };
            } else {
                let v7 = *0x1::vector::borrow<u8>(v0, v3);
                let v8 = if (is_lower(v7)) {
                    true
                } else if (is_digit(v7)) {
                    true
                } else {
                    v7 == 45
                };
                assert!(v8, 5);
                if (!is_lower(v7)) {
                    v6 = false;
                };
            };
            v3 = v3 + 1;
        };
        assert!(v4 >= 1, 5);
        let v9 = if (v1 - v5 >= 4) {
            if (*0x1::vector::borrow<u8>(v0, v5) == 120) {
                if (*0x1::vector::borrow<u8>(v0, v5 + 1) == 110) {
                    if (*0x1::vector::borrow<u8>(v0, v5 + 2) == 45) {
                        *0x1::vector::borrow<u8>(v0, v5 + 3) == 45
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
        assert!(v6 || v9, 5);
    }

    fun assert_name(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        assert!(0x1::vector::length<u8>(v0) > 0 && 0x1::vector::length<u8>(v0) <= 48, 4);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(v0)) {
            let v2 = *0x1::vector::borrow<u8>(v0, v1);
            let v3 = if (is_upper(v2)) {
                true
            } else if (is_digit(v2)) {
                true
            } else {
                v2 == 95
            };
            assert!(v3, 4);
            v1 = v1 + 1;
        };
    }

    fun assert_rules(arg0: &vector<0x1::string::String>, arg1: &vector<0x1::string::String>, arg2: u8, arg3: &0x1::string::String) {
        assert!(0x1::vector::length<0x1::string::String>(arg0) > 0 && 0x1::vector::length<0x1::string::String>(arg0) <= 16, 5);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x1::string::String>(arg0)) {
            assert_host(0x1::vector::borrow<0x1::string::String>(arg0, v0));
            assert!(!seen_before(arg0, v0), 5);
            v0 = v0 + 1;
        };
        let v1 = vector[b"GET", b"HEAD", b"POST", b"PUT", b"PATCH", b"DELETE"];
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(arg1)) {
            assert!(0x1::vector::contains<vector<u8>>(&v1, 0x1::string::as_bytes(0x1::vector::borrow<0x1::string::String>(arg1, v2))), 5);
            assert!(!seen_before(arg1, v2), 5);
            v2 = v2 + 1;
        };
        assert!(arg2 >= 1 && arg2 <= 5, 5);
        let v3 = 0x1::string::as_bytes(arg3);
        if (arg2 == 1 || arg2 == 4) {
            assert!(0x1::vector::is_empty<u8>(v3), 5);
            return
        };
        assert!(0x1::vector::length<u8>(v3) > 0 && 0x1::vector::length<u8>(v3) <= 64, 5);
        let v4 = 0;
        while (v4 < 0x1::vector::length<u8>(v3)) {
            let v5 = *0x1::vector::borrow<u8>(v3, v4);
            if (arg2 == 5) {
                let v6 = if (v5 >= 32) {
                    if (v5 <= 126) {
                        v5 != 58
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v6, 5);
            } else {
                let v7 = if (is_upper(v5)) {
                    true
                } else if (is_lower(v5)) {
                    true
                } else if (is_digit(v5)) {
                    true
                } else if (v5 == 45) {
                    true
                } else {
                    v5 == 95
                };
                assert!(v7, 5);
            };
            v4 = v4 + 1;
        };
        let v8 = vector[b"host", b"content-length", b"transfer-encoding", b"connection", b"te", b"upgrade", b"trailer"];
        if (arg2 == 2) {
            let v9 = lowercase(v3);
            assert!(!0x1::vector::contains<vector<u8>>(&v8, &v9), 5);
        };
    }

    fun assert_sealed(arg0: &vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) <= 8192, 6);
        assert!(0x1::vector::length<u8>(arg1) < 128, 6);
        assert!(0x1::vector::length<u8>(arg0) > 34 + 0x1::vector::length<u8>(arg1), 6);
        assert!(*0x1::vector::borrow<u8>(arg0, 0) == 0, 6);
        let v0 = 0x2::address::to_bytes(0x1::type_name::original_id<Secret>());
        let v1 = 0;
        while (v1 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg0, 1 + v1) == *0x1::vector::borrow<u8>(&v0, v1), 6);
            v1 = v1 + 1;
        };
        assert!((*0x1::vector::borrow<u8>(arg0, 33) as u64) == 0x1::vector::length<u8>(arg1), 6);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg1)) {
            assert!(*0x1::vector::borrow<u8>(arg0, 34 + v2) == *0x1::vector::borrow<u8>(arg1, v2), 6);
            v2 = v2 + 1;
        };
        assert_sealed_body(*arg0);
    }

    fun assert_sealed_body(arg0: vector<u8>) {
        let v0 = 0x2::bcs::new(arg0);
        0x2::bcs::peel_u8(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        let v1 = 0x2::bcs::peel_vec_length(&mut v0);
        assert!(v1 >= 1 && v1 < 255, 6);
        let v2 = 0;
        while (v2 < v1) {
            0x2::bcs::peel_address(&mut v0);
            0x2::bcs::peel_u8(&mut v0);
            v2 = v2 + 1;
        };
        let v3 = (0x2::bcs::peel_u8(&mut v0) as u64);
        assert!(v3 >= 1 && v3 <= v1, 6);
        assert!(0x2::bcs::peel_u8(&mut v0) == 0, 6);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        assert!(0x2::bcs::peel_vec_length(&mut v0) == v1, 6);
        v2 = 0;
        while (v2 < v1) {
            0x2::bcs::peel_address(&mut v0);
            v2 = v2 + 1;
        };
        0x2::bcs::peel_address(&mut v0);
        let v4 = 0x2::bcs::peel_u8(&mut v0);
        assert!(v4 == 0 || v4 == 1, 6);
        let v5 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v6 = if (v4 == 0) {
            17
        } else {
            1
        };
        assert!(0x1::vector::length<u8>(&v5) >= v6, 6);
        if (0x2::bcs::peel_bool(&mut v0)) {
            let v7 = 0x2::bcs::peel_vec_u8(&mut v0);
            assert!(0x1::vector::is_empty<u8>(&v7), 6);
        };
        if (v4 == 1) {
            0x2::bcs::peel_address(&mut v0);
        };
        let v8 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v8), 6);
    }

    fun assert_serving_enclave(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: bool, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::admits(arg0, arg2, v0, arg3), 9);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg2, v0) || arg1, 9);
    }

    public fun ciphertext(arg0: &Secret) : &vector<u8> {
        &arg0.ciphertext
    }

    public fun dev_ok(arg0: &Secret) : bool {
        arg0.dev_ok
    }

    public fun group_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x1::string::String) : Secret {
        let v0 = SecretKey{name: *arg1};
        *0x2::dynamic_field::borrow<SecretKey, Secret>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)
    }

    public fun group_vault(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup) : Vault {
        vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0))
    }

    public fun has_account_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg1: &0x1::string::String) : bool {
        let v0 = SecretKey{name: *arg1};
        0x2::dynamic_field::exists<SecretKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg0), v0)
    }

    public fun has_app_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg1: &0x1::string::String) : bool {
        let v0 = SecretKey{name: *arg1};
        0x2::dynamic_field::exists<SecretKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid(arg0), v0)
    }

    public fun has_group_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x1::string::String) : bool {
        let v0 = SecretKey{name: *arg1};
        0x2::dynamic_field::exists<SecretKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)
    }

    public fun has_platform_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x1::string::String) : bool {
        let v0 = SecretKey{name: *arg1};
        0x2::dynamic_field::exists<SecretKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid(arg0), v0)
    }

    public fun hosts(arg0: &Secret) : &vector<0x1::string::String> {
        &arg0.hosts
    }

    public fun identity(arg0: &Secret) : &vector<u8> {
        &arg0.identity
    }

    fun is_digit(arg0: u8) : bool {
        arg0 >= 48 && arg0 <= 57
    }

    fun is_lower(arg0: u8) : bool {
        arg0 >= 97 && arg0 <= 122
    }

    fun is_upper(arg0: u8) : bool {
        arg0 >= 65 && arg0 <= 90
    }

    fun lowercase(arg0: &vector<u8>) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            let v2 = *0x1::vector::borrow<u8>(arg0, v1);
            let v3 = if (is_upper(v2)) {
                v2 + 32
            } else {
                v2
            };
            0x1::vector::push_back<u8>(&mut v0, v3);
            v1 = v1 + 1;
        };
        v0
    }

    public fun methods(arg0: &Secret) : &vector<0x1::string::String> {
        &arg0.methods
    }

    fun name_in(arg0: &vector<u8>) : 0x1::string::String {
        let v0 = b"";
        let v1 = 73;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, v1));
            v1 = v1 + 1;
        };
        0x1::string::utf8(v0)
    }

    public fun next_account_identity(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg1: &0x1::string::String, arg2: &vector<0x1::string::String>, arg3: &vector<0x1::string::String>, arg4: u8, arg5: &0x1::string::String, arg6: bool) : vector<u8> {
        let v0 = vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg0));
        let v1 = 0x1::string::utf8(b"agent");
        secret_identity(3, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent>(arg0), v0.seq + 1, rules_hash(&v1, arg2, arg3, arg4, arg5, arg6), arg1)
    }

    public fun next_app_identity(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &vector<0x1::string::String>, arg4: &vector<0x1::string::String>, arg5: u8, arg6: &0x1::string::String, arg7: bool) : vector<u8> {
        let v0 = vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid(arg0));
        secret_identity(2, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp>(arg0), v0.seq + 1, rules_hash(arg2, arg3, arg4, arg5, arg6, arg7), arg1)
    }

    public fun next_group_identity(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &vector<0x1::string::String>, arg4: &vector<0x1::string::String>, arg5: u8, arg6: &0x1::string::String, arg7: bool) : vector<u8> {
        let v0 = vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0));
        secret_identity(1, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg0), v0.seq + 1, rules_hash(arg2, arg3, arg4, arg5, arg6, arg7), arg1)
    }

    public fun next_platform_identity(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x1::string::String, arg2: &vector<0x1::string::String>, arg3: &vector<0x1::string::String>, arg4: u8, arg5: &0x1::string::String, arg6: bool) : vector<u8> {
        let v0 = vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid(arg0));
        let v1 = 0x1::string::utf8(b"platform");
        secret_identity(4, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig>(arg0), v0.seq + 1, rules_hash(&v1, arg2, arg3, arg4, arg5, arg6), arg1)
    }

    public fun place_basic_pass() : u8 {
        5
    }

    public fun place_basic_user() : u8 {
        4
    }

    public fun place_bearer() : u8 {
        1
    }

    public fun place_header() : u8 {
        2
    }

    public fun place_query() : u8 {
        3
    }

    public fun placement(arg0: &Secret) : u8 {
        arg0.placement
    }

    public fun placement_name(arg0: &Secret) : &0x1::string::String {
        &arg0.placement_name
    }

    public fun platform_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x1::string::String) : Secret {
        let v0 = SecretKey{name: *arg1};
        *0x2::dynamic_field::borrow<SecretKey, Secret>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid(arg0), v0)
    }

    public fun platform_vault(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig) : Vault {
        vault(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid(arg0))
    }

    fun put_group_secret(arg0: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: u8, arg7: 0x1::string::String, arg8: bool, arg9: address, arg10: &0x2::clock::Clock) {
        assert_app_slug(&arg2);
        let v0 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg0);
        set(v0, 1, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg0), arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner_epoch(arg0), arg9, arg10);
    }

    public(friend) entry fun remove_account_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg3, arg4, arg5);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::account(arg1) == v0, 11);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid_mut(arg1);
        remove(v1, 3, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent>(arg1), arg2, v0);
    }

    public(friend) entry fun remove_app_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg3, arg4, arg5);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::is_contributor(arg1, v0), 2);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid_mut(arg1);
        remove(v1, 2, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp>(arg1), arg2, v0);
    }

    public(friend) entry fun remove_group_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg3, arg4, arg5);
        assert!(v0 == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner(arg1), 12);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1);
        remove(v1, 1, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1), arg2, v0);
    }

    public(friend) entry fun remove_group_secret_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: 0x1::string::String, arg5: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg5, arg6, arg7);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_admin(arg1, arg2, arg3, v0), 13);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1);
        remove(v1, 1, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1), arg4, v0);
    }

    public(friend) entry fun remove_platform_secret(arg0: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg2: 0x1::string::String, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid_mut(arg0);
        remove(v0, 4, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig>(arg0), arg2, 0x2::tx_context::sender(arg3));
    }

    public fun rules_hash(arg0: &0x1::string::String, arg1: &vector<0x1::string::String>, arg2: &vector<0x1::string::String>, arg3: u8, arg4: &0x1::string::String, arg5: bool) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x1::string::String>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u8>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<bool>(&arg5));
        0x2::hash::blake2b256(&v0)
    }

    public fun scope_account() : u8 {
        3
    }

    public fun scope_app() : u8 {
        2
    }

    public fun scope_group() : u8 {
        1
    }

    public fun scope_platform() : u8 {
        4
    }

    entry fun seal_approve_account(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg8: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_agent_enclave(arg2, assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg2), &arg0), arg8, arg9, arg10);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::run_granted(arg7, arg2, 0x2::tx_context::sender(arg10), arg3, &arg4, &arg5, &arg6, arg9), 9);
    }

    entry fun seal_approve_account_group(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg3: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg5: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg11: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_agent_enclave(arg2, assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg2), &arg0), arg11, arg12, arg13);
        let v0 = name_in(&arg0);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::shares(arg2, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg3), &v0), 9);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::group_run_granted(arg3, arg4, arg5, arg2, arg10, 0x2::tx_context::sender(arg13), arg6, &arg7, &arg8, &arg9, arg12), 9);
    }

    entry fun seal_approve_account_unattended(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg3: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg5: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg11: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_agent_enclave(arg2, assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid(arg2), &arg0), arg11, arg12, arg13);
        let v0 = name_in(&arg0);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::shares(arg2, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg3), &v0), 9);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::unattended_started(arg3, arg4, arg5, arg2, arg10, arg11, 0x2::tx_context::sender(arg13), arg6, &arg7, &arg8, &arg9, arg12), 9);
    }

    entry fun seal_approve_app(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg3: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::app_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp>(arg2)), 10);
        assert_serving_enclave(arg3, assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid(arg2), &arg0), arg4, arg5, arg6);
        let v0 = 0x2::tx_context::sender(arg6);
        if (!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg4, v0)) {
            let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg4, v0);
            let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg4, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v1));
            assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::is_contributor(arg2, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_operator(&v2)), 9);
        };
    }

    entry fun seal_approve_group(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        let v0 = SecretKey{name: name_in(&arg0)};
        assert!(0x2::dynamic_field::borrow<SecretKey, Secret>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg2), v0).owner_epoch == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner_epoch(arg2), 9);
        assert_serving_enclave(arg2, assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg2), &arg0), arg3, arg4, arg5);
    }

    entry fun seal_approve_platform(arg0: vector<u8>, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::providers::Providers, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        let v0 = 0x2::tx_context::sender(arg5);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg3, v0, arg4), 9);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg3, v0);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg3, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v1));
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v2) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_intelligence(), 9);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::providers::is_platform_operator(arg2, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_operator(&v2)), 9);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg3, v0) || assert_current(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid(arg1), &arg0), 9);
    }

    public fun secret_identity(arg0: u8, arg1: 0x2::object::ID, arg2: u64, arg3: vector<u8>, arg4: &0x1::string::String) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, arg3);
        0x1::vector::append<u8>(&mut v0, *0x1::string::as_bytes(arg4));
        v0
    }

    public fun secret_owner_epoch(arg0: &Secret) : u64 {
        arg0.owner_epoch
    }

    fun seen_before(arg0: &vector<0x1::string::String>, arg1: u64) : bool {
        let v0 = 0;
        while (v0 < arg1) {
            if (*0x1::vector::borrow<0x1::string::String>(arg0, v0) == *0x1::vector::borrow<0x1::string::String>(arg0, arg1)) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    fun set(arg0: &mut 0x2::object::UID, arg1: u8, arg2: 0x2::object::ID, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: u8, arg9: 0x1::string::String, arg10: bool, arg11: u64, arg12: address, arg13: &0x2::clock::Clock) {
        assert_name(&arg3);
        assert_rules(&arg6, &arg7, arg8, &arg9);
        let v0 = vault(arg0);
        let v1 = v0.seq + 1;
        let v2 = secret_identity(arg1, arg2, v1, rules_hash(&arg4, &arg6, &arg7, arg8, &arg9, arg10), &arg3);
        assert_sealed(&arg5, &v2);
        v0.seq = v1;
        let v3 = Secret{
            ciphertext     : arg5,
            identity       : v2,
            version        : v1,
            app            : arg4,
            hosts          : arg6,
            methods        : arg7,
            placement      : arg8,
            placement_name : arg9,
            dev_ok         : arg10,
            updated_ms     : 0x2::clock::timestamp_ms(arg13),
            updated_by     : arg12,
            owner_epoch    : arg11,
        };
        let v4 = SecretKey{name: arg3};
        if (0x2::dynamic_field::exists<SecretKey>(arg0, v4)) {
            *0x2::dynamic_field::borrow_mut<SecretKey, Secret>(arg0, v4) = v3;
        } else {
            assert!(v0.count < 64, 7);
            v0.count = v0.count + 1;
            0x2::dynamic_field::add<SecretKey, Secret>(arg0, v4, v3);
        };
        let v5 = VaultKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VaultKey>(arg0, v5)) {
            let v6 = VaultKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<VaultKey, Vault>(arg0, v6) = v0;
        } else {
            let v7 = VaultKey{dummy_field: false};
            0x2::dynamic_field::add<VaultKey, Vault>(arg0, v7, v0);
        };
        let v8 = SecretSet{
            scope   : arg1,
            owner   : arg2,
            name    : arg3,
            app     : arg4,
            version : v1,
            hosts   : arg6,
            dev_ok  : arg10,
            by      : arg12,
        };
        0x2::event::emit_authenticated<SecretSet>(v8);
    }

    public(friend) entry fun set_account_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: u8, arg7: 0x1::string::String, arg8: bool, arg9: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg9, arg10, arg11);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::account(arg1) == v0, 11);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::uid_mut(arg1);
        set(v1, 3, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent>(arg1), arg2, 0x1::string::utf8(b"agent"), arg3, arg4, arg5, arg6, arg7, arg8, 0, v0, arg10);
    }

    public(friend) entry fun set_app_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<0x1::string::String>, arg6: vector<0x1::string::String>, arg7: u8, arg8: 0x1::string::String, arg9: bool, arg10: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg10, arg11, arg12);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::is_contributor(arg1, v0), 2);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::has_bundle(arg1, arg3), 5);
        let v1 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::uid_mut(arg1);
        set(v1, 2, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app::ReefApp>(arg1), arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, 0, v0, arg11);
    }

    public(friend) entry fun set_group_secret(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<0x1::string::String>, arg6: vector<0x1::string::String>, arg7: u8, arg8: 0x1::string::String, arg9: bool, arg10: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg10, arg11, arg12);
        assert!(v0 == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner(arg1), 12);
        put_group_secret(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, v0, arg11);
    }

    public(friend) entry fun set_group_secret_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<u8>, arg7: vector<0x1::string::String>, arg8: vector<0x1::string::String>, arg9: u8, arg10: 0x1::string::String, arg11: bool, arg12: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg12, arg13, arg14);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_admin(arg1, arg2, arg3, v0), 13);
        put_group_secret(arg1, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, v0, arg13);
    }

    public(friend) entry fun set_platform_secret(arg0: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: u8, arg7: 0x1::string::String, arg8: bool, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::uid_mut(arg0);
        set(v0, 4, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig>(arg0), arg2, 0x1::string::utf8(b"platform"), arg3, arg4, arg5, arg6, arg7, arg8, 0, 0x2::tx_context::sender(arg10), arg9);
    }

    public fun updated_by(arg0: &Secret) : address {
        arg0.updated_by
    }

    public fun updated_ms(arg0: &Secret) : u64 {
        arg0.updated_ms
    }

    fun vault(arg0: &0x2::object::UID) : Vault {
        let v0 = VaultKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VaultKey>(arg0, v0)) {
            let v2 = VaultKey{dummy_field: false};
            *0x2::dynamic_field::borrow<VaultKey, Vault>(arg0, v2)
        } else {
            Vault{count: 0, seq: 0}
        }
    }

    public fun vault_count(arg0: &Vault) : u64 {
        arg0.count
    }

    public fun vault_seq(arg0: &Vault) : u64 {
        arg0.seq
    }

    public fun version(arg0: &Secret) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

