module 0x2d30a42af4fb7f113c68884dd52e6541c318058159e9cb3867060139934e1770::registry {
    struct Registry has key {
        id: 0x2::object::UID,
        namespace: vector<u8>,
        log_key: vector<u8>,
        size: u64,
        root: vector<u8>,
        timestamp: u64,
        sequence: u64,
        freezes: 0x2::table::Table<vector<u8>, vector<u8>>,
    }

    struct RegistryCreated has copy, drop {
        registry: 0x2::object::ID,
        sequence: u64,
        namespace: vector<u8>,
        log_key: vector<u8>,
        size: u64,
        root: vector<u8>,
        timestamp: u64,
    }

    struct HeadAdvanced has copy, drop {
        registry: 0x2::object::ID,
        sequence: u64,
        size: u64,
        root: vector<u8>,
        timestamp: u64,
        signature: vector<u8>,
    }

    struct FreezeAnchored has copy, drop {
        registry: 0x2::object::ID,
        sequence: u64,
        size: u64,
        root: vector<u8>,
        timestamp: u64,
        race_id: vector<u8>,
        record_hash: vector<u8>,
        leaf_index: u64,
    }

    entry fun advance(arg0: &mut Registry, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: vector<vector<u8>>) {
        apply_head(arg0, arg1, arg2, arg3, arg4, &arg5);
    }

    entry fun advance_with_freeze(arg0: &mut Registry, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: vector<vector<u8>>, arg6: vector<u8>, arg7: vector<u8>, arg8: u64, arg9: vector<vector<u8>>) {
        apply_head(arg0, arg1, arg2, arg3, arg4, &arg5);
        fill_freeze(arg0, arg6, arg7, arg8, &arg9);
    }

    entry fun anchor_freeze(arg0: &mut Registry, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: vector<vector<u8>>) {
        arg0.sequence = arg0.sequence + 1;
        fill_freeze(arg0, arg1, arg2, arg3, &arg4);
    }

    fun apply_head(arg0: &mut Registry, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: &vector<vector<u8>>) {
        check_head_fields(arg1, &arg2, arg3);
        let v0 = treehead_message(arg1, arg2, arg3);
        assert!(0x2::ed25519::ed25519_verify(&arg4, &arg0.log_key, &v0), 2);
        assert!(arg1 >= arg0.size, 3);
        assert!(arg3 >= arg0.timestamp, 4);
        assert!(extends(arg0.size, arg1, arg0.root, arg2, arg5), 5);
        arg0.sequence = arg0.sequence + 1;
        arg0.size = arg1;
        arg0.root = arg2;
        arg0.timestamp = arg3;
        let v1 = HeadAdvanced{
            registry  : 0x2::object::id<Registry>(arg0),
            sequence  : arg0.sequence,
            size      : arg1,
            root      : arg2,
            timestamp : arg3,
            signature : arg4,
        };
        0x2::event::emit<HeadAdvanced>(v1);
    }

    fun check_head_fields(arg0: u64, arg1: &vector<u8>, arg2: u64) {
        assert!(arg0 <= 9007199254740991 && arg2 <= 9007199254740991, 1);
        assert!(0x1::vector::length<u8>(arg1) == 32 && (arg0 != 0 || *arg1 == x"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"), 1);
    }

    entry fun create(arg0: vector<u8>, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = new_registry(arg0, arg1, arg2, arg3, arg4, arg5);
        let v1 = RegistryCreated{
            registry  : 0x2::object::id<Registry>(&v0),
            sequence  : v0.sequence,
            namespace : arg0,
            log_key   : arg1,
            size      : arg2,
            root      : arg3,
            timestamp : arg4,
        };
        0x2::event::emit<RegistryCreated>(v1);
        0x2::transfer::share_object<Registry>(v0);
    }

    fun extends(arg0: u64, arg1: u64, arg2: vector<u8>, arg3: vector<u8>, arg4: &vector<vector<u8>>) : bool {
        if (arg0 == arg1) {
            return 0x1::vector::is_empty<vector<u8>>(arg4) && arg2 == arg3
        };
        if (arg0 == 0) {
            return 0x1::vector::is_empty<vector<u8>>(arg4) && arg2 == x"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        };
        if (0x1::vector::is_empty<vector<u8>>(arg4)) {
            return false
        };
        let v0 = arg1 - 1;
        let v1 = arg0 - 1;
        while (odd(v1)) {
            v1 = v1 >> 1;
            v0 = v0 >> 1;
        };
        let (v2, v3) = if (v1 == 0) {
            (arg2, 0)
        } else {
            (*0x1::vector::borrow<vector<u8>>(arg4, 0), 1)
        };
        let v4 = v3;
        let v5 = v2;
        if (0x1::vector::length<u8>(&v5) != 32) {
            return false
        };
        let v6 = v5;
        while (v4 < 0x1::vector::length<vector<u8>>(arg4)) {
            let v7 = *0x1::vector::borrow<vector<u8>>(arg4, v4);
            if (v0 == 0 || 0x1::vector::length<u8>(&v7) != 32) {
                return false
            };
            if (odd(v1) || v1 == v0) {
                let v8 = v5;
                v5 = node(v7, v8);
                v6 = node(v7, v6);
                while (v1 != 0 && !odd(v1)) {
                    v1 = v1 >> 1;
                    v0 = v0 >> 1;
                };
            } else {
                v6 = node(v6, v7);
            };
            v1 = v1 >> 1;
            v0 = v0 >> 1;
            v4 = v4 + 1;
        };
        if (v0 == 0) {
            if (v5 == arg2) {
                v6 == arg3
            } else {
                false
            }
        } else {
            false
        }
    }

    fun fill_freeze(arg0: &mut Registry, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: &vector<vector<u8>>) {
        assert!(valid_race_id(&arg1), 8);
        assert!(!0x2::table::contains<vector<u8>, vector<u8>>(&arg0.freezes, arg1), 7);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 6);
        assert!(includes(freeze_leaf(arg1, arg2), arg3, arg0.size, arg0.root, arg4), 6);
        0x2::table::add<vector<u8>, vector<u8>>(&mut arg0.freezes, arg1, arg2);
        let v0 = FreezeAnchored{
            registry    : 0x2::object::id<Registry>(arg0),
            sequence    : arg0.sequence,
            size        : arg0.size,
            root        : arg0.root,
            timestamp   : arg0.timestamp,
            race_id     : arg1,
            record_hash : arg2,
            leaf_index  : arg3,
        };
        0x2::event::emit<FreezeAnchored>(v0);
    }

    fun freeze_leaf(arg0: vector<u8>, arg1: vector<u8>) : vector<u8> {
        let v0 = b"{\"pf\":\"pf-v1\",\"recordHash\":\"";
        0x1::vector::append<u8>(&mut v0, 0x2::hex::encode(arg1));
        0x1::vector::append<u8>(&mut v0, b"\",\"target\":{\"id\":\"");
        0x1::vector::append<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, b"\",\"recordType\":\"freeze\",\"scope\":\"race\"},\"type\":\"logentry\"}");
        let v1 = x"00";
        0x1::vector::append<u8>(&mut v1, 0x1::hash::sha2_256(v0));
        0x1::hash::sha2_256(v1)
    }

    fun includes(arg0: vector<u8>, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: &vector<vector<u8>>) : bool {
        if (arg1 >= arg2) {
            return false
        };
        let v0 = arg2 - 1;
        let v1 = arg1;
        let v2 = 0;
        let v3 = arg0;
        while (v2 < 0x1::vector::length<vector<u8>>(arg4)) {
            let v4 = *0x1::vector::borrow<vector<u8>>(arg4, v2);
            if (v0 == 0 || 0x1::vector::length<u8>(&v4) != 32) {
                return false
            };
            if (odd(v1) || v1 == v0) {
                v3 = node(v4, v3);
                while (v1 != 0 && !odd(v1)) {
                    v1 = v1 >> 1;
                    v0 = v0 >> 1;
                };
            } else {
                v3 = node(v3, v4);
            };
            v1 = v1 >> 1;
            v0 = v0 >> 1;
            v2 = v2 + 1;
        };
        v0 == 0 && v3 == arg3
    }

    fun new_registry(arg0: vector<u8>, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : Registry {
        assert!(0x1::vector::length<u8>(&arg1) == 32, 1);
        check_head_fields(arg2, &arg3, arg4);
        Registry{
            id        : 0x2::object::new(arg5),
            namespace : arg0,
            log_key   : arg1,
            size      : arg2,
            root      : arg3,
            timestamp : arg4,
            sequence  : 0,
            freezes   : 0x2::table::new<vector<u8>, vector<u8>>(arg5),
        }
    }

    fun node(arg0: vector<u8>, arg1: vector<u8>) : vector<u8> {
        let v0 = x"01";
        0x1::vector::append<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::hash::sha2_256(v0)
    }

    fun odd(arg0: u64) : bool {
        arg0 & 1 == 1
    }

    fun treehead_message(arg0: u64, arg1: vector<u8>, arg2: u64) : vector<u8> {
        let v0 = b"{\"pf\":\"pf-v1\",\"rootHash\":\"";
        0x1::vector::append<u8>(&mut v0, 0x2::hex::encode(arg1));
        0x1::vector::append<u8>(&mut v0, b"\",\"timestamp\":");
        0x1::vector::append<u8>(&mut v0, 0x1::string::into_bytes(0x1::u64::to_string(arg2)));
        0x1::vector::append<u8>(&mut v0, b",\"treeSize\":");
        0x1::vector::append<u8>(&mut v0, 0x1::string::into_bytes(0x1::u64::to_string(arg0)));
        0x1::vector::append<u8>(&mut v0, b",\"type\":\"treehead\"}");
        let v1 = b"nalcapone/pf/v1/sig";
        0x1::vector::append<u8>(&mut v1, x"00");
        0x1::vector::append<u8>(&mut v1, b"treehead");
        0x1::vector::append<u8>(&mut v1, x"00");
        0x1::vector::append<u8>(&mut v1, 0x1::hash::sha2_256(v0));
        v1
    }

    fun valid_race_id(arg0: &vector<u8>) : bool {
        if (0x1::vector::is_empty<u8>(arg0) || 0x1::vector::length<u8>(arg0) > 128) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            let v1 = *0x1::vector::borrow<u8>(arg0, v0);
            let v2 = if (48 <= v1 && v1 <= 57) {
                true
            } else if (65 <= v1 && v1 <= 90) {
                true
            } else if (97 <= v1 && v1 <= 122) {
                true
            } else if (v1 == 95) {
                true
            } else {
                v1 == 45
            };
            if (!v2) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    // decompiled from Move bytecode v7
}

