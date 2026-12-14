module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::keys {
    struct KeyRegistry has key {
        id: 0x2::object::UID,
    }

    struct RingKey has copy, drop, store {
        vault: 0x2::object::ID,
    }

    struct KeyEntry has copy, drop, store {
        expires_at_ms: u64,
        principal: address,
    }

    struct KeyRing has key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        keys: 0x2::vec_map::VecMap<vector<u8>, KeyEntry>,
    }

    struct KeyRegistered has copy, drop {
        ring: 0x2::object::ID,
        vault: 0x2::object::ID,
        pubkey: vector<u8>,
        expires_at_ms: u64,
        principal: address,
    }

    struct KeyRemoved has copy, drop {
        ring: 0x2::object::ID,
        vault: 0x2::object::ID,
        pubkey: vector<u8>,
    }

    public fun remove(arg0: &mut KeyRing, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1), 1);
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg1);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(0x1::option::contains<address>(&v0, &v1), 2);
        if (!0x2::vec_map::contains<vector<u8>, KeyEntry>(&arg0.keys, &arg2)) {
            return
        };
        let (_, _) = 0x2::vec_map::remove<vector<u8>, KeyEntry>(&mut arg0.keys, &arg2);
        let v4 = KeyRemoved{
            ring   : 0x2::object::id<KeyRing>(arg0),
            vault  : arg0.vault,
            pubkey : arg2,
        };
        0x2::event::emit<KeyRemoved>(v4);
    }

    public fun can_sign(arg0: &KeyRing, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: &vector<u8>, arg3: &0x2::clock::Clock) : bool {
        if (arg0.vault != 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1)) {
            return false
        };
        let v0 = 0x2::vec_map::try_get<vector<u8>, KeyEntry>(&arg0.keys, arg2);
        if (0x1::option::is_none<KeyEntry>(&v0)) {
            return false
        };
        let v1 = 0x1::option::destroy_some<KeyEntry>(v0);
        v1.expires_at_ms > 0x2::clock::timestamp_ms(arg3) && 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg1) == 0x1::option::some<address>(v1.principal)
    }

    fun drop_expired(arg0: &mut KeyRing, arg1: u64) {
        let v0 = 0;
        while (v0 < 0x2::vec_map::length<vector<u8>, KeyEntry>(&arg0.keys)) {
            let (_, v2) = 0x2::vec_map::get_entry_by_idx<vector<u8>, KeyEntry>(&arg0.keys, v0);
            if (v2.expires_at_ms <= arg1) {
                let (v3, _) = 0x2::vec_map::remove_entry_by_idx<vector<u8>, KeyEntry>(&mut arg0.keys, v0);
                let v5 = KeyRemoved{
                    ring   : 0x2::object::id<KeyRing>(arg0),
                    vault  : arg0.vault,
                    pubkey : v3,
                };
                0x2::event::emit<KeyRemoved>(v5);
                continue
            };
            v0 = v0 + 1;
        };
    }

    public fun entry_expires_at_ms(arg0: &KeyEntry) : u64 {
        arg0.expires_at_ms
    }

    public fun entry_principal(arg0: &KeyEntry) : address {
        arg0.principal
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = KeyRegistry{id: 0x2::object::new(arg0)};
        0x2::transfer::share_object<KeyRegistry>(v0);
    }

    fun is_compressed_key(arg0: &vector<u8>) : bool {
        0x1::vector::length<u8>(arg0) == 33 && (*0x1::vector::borrow<u8>(arg0, 0) == 2 || *0x1::vector::borrow<u8>(arg0, 0) == 3)
    }

    public fun is_live(arg0: &KeyRing, arg1: &vector<u8>, arg2: &0x2::clock::Clock) : bool {
        let v0 = 0x2::vec_map::try_get<vector<u8>, KeyEntry>(&arg0.keys, arg1);
        0x1::option::is_some<KeyEntry>(&v0) && 0x1::option::borrow<KeyEntry>(&v0).expires_at_ms > 0x2::clock::timestamp_ms(arg2)
    }

    public fun max_key_lifetime_ms() : u64 {
        1800000
    }

    public fun max_live_keys() : u64 {
        8
    }

    public fun open(arg0: &mut KeyRegistry, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1);
        let v1 = RingKey{vault: v0};
        let v2 = KeyRing{
            id    : 0x2::derived_object::claim<RingKey>(&mut arg0.id, v1),
            vault : v0,
            keys  : 0x2::vec_map::empty<vector<u8>, KeyEntry>(),
        };
        let v3 = &mut v2;
        register(v3, arg1, arg2, arg3, arg4, arg5);
        0x2::transfer::share_object<KeyRing>(v2);
    }

    public fun prune(arg0: &mut KeyRing, arg1: &0x2::clock::Clock) {
        drop_expired(arg0, 0x2::clock::timestamp_ms(arg1));
    }

    public fun register(arg0: &mut KeyRing, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1), 1);
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg1);
        let v1 = 0x2::tx_context::sender(arg5);
        assert!(0x1::option::contains<address>(&v0, &v1), 2);
        assert!(is_compressed_key(&arg2), 3);
        let v2 = 0x2::clock::timestamp_ms(arg4);
        assert!(arg3 > v2 && arg3 - v2 <= 1800000, 4);
        drop_expired(arg0, v2);
        if (0x2::vec_map::contains<vector<u8>, KeyEntry>(&arg0.keys, &arg2)) {
            let (_, _) = 0x2::vec_map::remove<vector<u8>, KeyEntry>(&mut arg0.keys, &arg2);
        } else if (0x2::vec_map::length<vector<u8>, KeyEntry>(&arg0.keys) >= 8) {
            let (v5, _) = 0x2::vec_map::remove_entry_by_idx<vector<u8>, KeyEntry>(&mut arg0.keys, 0);
            let v7 = KeyRemoved{
                ring   : 0x2::object::id<KeyRing>(arg0),
                vault  : arg0.vault,
                pubkey : v5,
            };
            0x2::event::emit<KeyRemoved>(v7);
        };
        let v8 = 0x2::tx_context::sender(arg5);
        let v9 = KeyEntry{
            expires_at_ms : arg3,
            principal     : v8,
        };
        0x2::vec_map::insert<vector<u8>, KeyEntry>(&mut arg0.keys, arg2, v9);
        let v10 = KeyRegistered{
            ring          : 0x2::object::id<KeyRing>(arg0),
            vault         : arg0.vault,
            pubkey        : arg2,
            expires_at_ms : arg3,
            principal     : v8,
        };
        0x2::event::emit<KeyRegistered>(v10);
    }

    public fun ring_address(arg0: 0x2::object::ID, arg1: 0x2::object::ID) : address {
        let v0 = RingKey{vault: arg1};
        0x2::derived_object::derive_address<RingKey>(arg0, v0)
    }

    public fun ring_keys(arg0: &KeyRing) : &0x2::vec_map::VecMap<vector<u8>, KeyEntry> {
        &arg0.keys
    }

    public fun ring_vault(arg0: &KeyRing) : 0x2::object::ID {
        arg0.vault
    }

    // decompiled from Move bytecode v7
}

