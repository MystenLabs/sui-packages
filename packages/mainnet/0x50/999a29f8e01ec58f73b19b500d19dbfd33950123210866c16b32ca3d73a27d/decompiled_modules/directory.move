module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory {
    struct Slot has copy, drop, store {
        operator: address,
        url: 0x1::string::String,
        key: 0x1::option::Option<address>,
        retired: bool,
        banned: bool,
        registered_ms: u64,
        seen_ms: u64,
    }

    struct Key has copy, drop, store {
        slot: u64,
        public_key: vector<u8>,
        image: u64,
        attested_ms: u64,
        expires_ms: u64,
        retired_ms: u64,
        tls_key_hash: vector<u8>,
    }

    struct Directory has store {
        tag: vector<u8>,
        images: 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::Images,
        slots: 0x2::table::Table<u64, Slot>,
        next_slot: u64,
        live: vector<u64>,
        keys: 0x2::table::Table<address, Key>,
        per_operator: 0x2::table::Table<address, u64>,
    }

    struct Listing has copy, drop, store {
        slot: u64,
        url: 0x1::string::String,
        key: address,
        public_key: vector<u8>,
        operator: address,
        seen_ms: u64,
        tls_key_hash: vector<u8>,
    }

    struct ImageAdded has copy, drop {
        tag: vector<u8>,
        image: u64,
    }

    struct ImageRevoked has copy, drop {
        tag: vector<u8>,
        image: u64,
    }

    struct SlotRegistered has copy, drop {
        tag: vector<u8>,
        slot: u64,
        operator: address,
        url: 0x1::string::String,
    }

    struct SlotUpdated has copy, drop {
        tag: vector<u8>,
        slot: u64,
        url: 0x1::string::String,
    }

    struct SlotRetired has copy, drop {
        tag: vector<u8>,
        slot: u64,
    }

    struct SlotEvicted has copy, drop {
        tag: vector<u8>,
        slot: u64,
        by: address,
    }

    struct SlotCleanedUp has copy, drop {
        tag: vector<u8>,
        slot: u64,
        last_seen_ms: u64,
        by: address,
    }

    struct SlotBanned has copy, drop {
        tag: vector<u8>,
        slot: u64,
        banned: bool,
        by: address,
    }

    struct KeyAttested has copy, drop {
        tag: vector<u8>,
        slot: u64,
        key: address,
        image: u64,
        expires_ms: u64,
        tls_key_hash: vector<u8>,
    }

    struct KeyRetired has copy, drop {
        tag: vector<u8>,
        slot: u64,
        key: address,
    }

    public(friend) fun new(arg0: vector<u8>, arg1: &mut 0x2::tx_context::TxContext) : Directory {
        Directory{
            tag          : arg0,
            images       : 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::new(arg1),
            slots        : 0x2::table::new<u64, Slot>(arg1),
            next_slot    : 0,
            live         : vector[],
            keys         : 0x2::table::new<address, Key>(arg1),
            per_operator : 0x2::table::new<address, u64>(arg1),
        }
    }

    public(friend) fun add_image(arg0: &mut Directory, arg1: 0x1::string::String, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: &0x2::clock::Clock) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::add(&mut arg0.images, arg1, arg2, arg3, arg4, arg5, arg6);
        let v1 = ImageAdded{
            tag   : arg0.tag,
            image : v0,
        };
        0x2::event::emit_authenticated<ImageAdded>(v1);
        v0
    }

    fun assert_operator(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg1: address) {
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::has_operator(arg0, arg1), 1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator(arg0, arg1);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator_banned(&v0), 2);
    }

    fun assert_slot_operator(arg0: &Directory, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(arg1 < arg0.next_slot, 6);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) == 0x2::table::borrow<u64, Slot>(&arg0.slots, arg1).operator, 7);
    }

    fun assert_url(arg0: &0x1::string::String) {
        assert!(0x1::string::length(arg0) <= 256, 3);
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = b"https://";
        let v2 = 0x1::vector::length<u8>(&v1);
        assert!(0x1::vector::length<u8>(v0) > v2, 4);
        let v3 = 0;
        while (v3 < v2) {
            assert!(*0x1::vector::borrow<u8>(v0, v3) == *0x1::vector::borrow<u8>(&v1, v3), 4);
            v3 = v3 + 1;
        };
    }

    public(friend) fun attest(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: 0x2::object::ID, arg3: u64, arg4: 0x2::nitro_attestation::NitroAttestationDocument, arg5: bool, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        attest_key(arg0, arg1, arg2, arg3, arg4, arg5, tls_key_hash_of(0x2::nitro_attestation::nonce(&arg4)), arg6, arg7, arg8);
    }

    fun attest_key(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: 0x2::object::ID, arg3: u64, arg4: 0x2::nitro_attestation::NitroAttestationDocument, arg5: bool, arg6: vector<u8>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        assert_slot_operator(arg0, arg3, arg7, arg8, arg9);
        let v0 = 0x2::table::borrow<u64, Slot>(&arg0.slots, arg3);
        assert!(!v0.retired, 8);
        assert!(!v0.banned, 9);
        assert_operator(arg1, v0.operator);
        let v1 = binding(arg0.tag, arg2, arg3);
        let (v2, v3) = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::check(&arg0.images, &arg4, &v1, arg5, arg8);
        let v4 = v3;
        let v5 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_address(&v4);
        let v6 = 0x2::clock::timestamp_ms(arg8);
        let v7 = v6 + 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_ttl_ms();
        if (0x2::table::contains<address, Key>(&arg0.keys, v5)) {
            let v8 = 0x2::table::borrow_mut<address, Key>(&mut arg0.keys, v5);
            assert!(v8.slot == arg3 && v8.retired_ms == 0, 10);
            v8.image = v2;
            v8.expires_ms = v7;
            v8.tls_key_hash = arg6;
        } else {
            retire_current_key(arg0, arg3, v6);
            let v9 = Key{
                slot         : arg3,
                public_key   : v4,
                image        : v2,
                attested_ms  : v6,
                expires_ms   : v7,
                retired_ms   : 0,
                tls_key_hash : arg6,
            };
            0x2::table::add<address, Key>(&mut arg0.keys, v5, v9);
        };
        if (!0x1::vector::contains<u64>(&arg0.live, &arg3)) {
            assert!(0x1::vector::length<u64>(&arg0.live) < 256, 13);
            0x1::vector::push_back<u64>(&mut arg0.live, arg3);
        };
        let v10 = 0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, arg3);
        v10.key = 0x1::option::some<address>(v5);
        v10.seen_ms = v6;
        let v11 = KeyAttested{
            tag          : arg0.tag,
            slot         : arg3,
            key          : v5,
            image        : v2,
            expires_ms   : v7,
            tls_key_hash : arg6,
        };
        0x2::event::emit_authenticated<KeyAttested>(v11);
    }

    public fun binding(arg0: vector<u8>, arg1: 0x2::object::ID, arg2: u64) : vector<u8> {
        0x1::vector::append<u8>(&mut arg0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut arg0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x2::hash::blake2b256(&arg0)
    }

    public(friend) fun clean_up(arg0: &mut Directory, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1 < arg0.next_slot, 6);
        let v0 = 0x2::table::borrow<u64, Slot>(&arg0.slots, arg1);
        let (v1, v2) = if (v0.seen_ms == 0) {
            (v0.registered_ms, 3600000)
        } else {
            (v0.seen_ms, 604800000)
        };
        let v3 = 0x2::clock::timestamp_ms(arg2);
        assert!(v3 >= v1 + v2, 14);
        retire_slot(arg0, arg1, v3);
        let v4 = SlotCleanedUp{
            tag          : arg0.tag,
            slot         : arg1,
            last_seen_ms : v1,
            by           : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit_authenticated<SlotCleanedUp>(v4);
    }

    public(friend) fun evict(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg1, 0x2::tx_context::sender(arg4)), 11);
        assert!(arg2 < arg0.next_slot, 6);
        retire_slot(arg0, arg2, 0x2::clock::timestamp_ms(arg3));
        let v0 = SlotEvicted{
            tag  : arg0.tag,
            slot : arg2,
            by   : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit_authenticated<SlotEvicted>(v0);
    }

    public fun has_key(arg0: &Directory, arg1: address) : bool {
        0x2::table::contains<address, Key>(&arg0.keys, arg1)
    }

    public(friend) fun heartbeat(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : u64 {
        let v0 = live_slot(arg0, arg1, 0x2::tx_context::sender(arg3), arg2);
        assert!(0x1::option::is_some<u64>(&v0), 12);
        let v1 = 0x1::option::destroy_some<u64>(v0);
        0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, v1).seen_ms = 0x2::clock::timestamp_ms(arg2);
        v1
    }

    public fun images(arg0: &Directory) : &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::Images {
        &arg0.images
    }

    public fun key(arg0: &Directory, arg1: address) : Key {
        *0x2::table::borrow<address, Key>(&arg0.keys, arg1)
    }

    public fun key_expires_ms(arg0: &Key) : u64 {
        arg0.expires_ms
    }

    public fun key_image(arg0: &Key) : u64 {
        arg0.image
    }

    public fun key_retired_ms(arg0: &Key) : u64 {
        arg0.retired_ms
    }

    public fun key_slot(arg0: &Key) : u64 {
        arg0.slot
    }

    public fun key_tls_key_hash(arg0: &Key) : vector<u8> {
        arg0.tls_key_hash
    }

    public fun listing(arg0: &Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64, arg3: &0x2::clock::Clock) : 0x1::option::Option<Listing> {
        if (arg2 >= arg0.next_slot) {
            return 0x1::option::none<Listing>()
        };
        let v0 = 0x2::table::borrow<u64, Slot>(&arg0.slots, arg2);
        if (0x1::option::is_none<address>(&v0.key)) {
            return 0x1::option::none<Listing>()
        };
        let v1 = *0x1::option::borrow<address>(&v0.key);
        if (live_slot(arg0, arg1, v1, arg3) != 0x1::option::some<u64>(arg2)) {
            return 0x1::option::none<Listing>()
        };
        let v2 = 0x2::table::borrow<address, Key>(&arg0.keys, v1);
        let v3 = Listing{
            slot         : arg2,
            url          : v0.url,
            key          : v1,
            public_key   : v2.public_key,
            operator     : v0.operator,
            seen_ms      : v0.seen_ms,
            tls_key_hash : v2.tls_key_hash,
        };
        0x1::option::some<Listing>(v3)
    }

    public fun listing_key(arg0: &Listing) : address {
        arg0.key
    }

    public fun listing_operator(arg0: &Listing) : address {
        arg0.operator
    }

    public fun listing_public_key(arg0: &Listing) : vector<u8> {
        arg0.public_key
    }

    public fun listing_seen_ms(arg0: &Listing) : u64 {
        arg0.seen_ms
    }

    public fun listing_slot(arg0: &Listing) : u64 {
        arg0.slot
    }

    public fun listing_tls_key_hash(arg0: &Listing) : vector<u8> {
        arg0.tls_key_hash
    }

    public fun listing_url(arg0: &Listing) : 0x1::string::String {
        arg0.url
    }

    public fun listings(arg0: &Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock) : vector<Listing> {
        let v0 = 0x1::vector::empty<Listing>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.live)) {
            let v2 = listing(arg0, arg1, *0x1::vector::borrow<u64>(&arg0.live, v1), arg2);
            if (0x1::option::is_some<Listing>(&v2)) {
                0x1::vector::push_back<Listing>(&mut v0, 0x1::option::destroy_some<Listing>(v2));
            };
            v1 = v1 + 1;
        };
        v0
    }

    public fun live_slot(arg0: &Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : 0x1::option::Option<u64> {
        if (!0x2::table::contains<address, Key>(&arg0.keys, arg2)) {
            return 0x1::option::none<u64>()
        };
        let v0 = 0x2::table::borrow<address, Key>(&arg0.keys, arg2);
        if (v0.retired_ms != 0 || 0x2::clock::timestamp_ms(arg3) >= v0.expires_ms) {
            return 0x1::option::none<u64>()
        };
        if (!0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::is_live(&arg0.images, v0.image)) {
            return 0x1::option::none<u64>()
        };
        let v1 = 0x2::table::borrow<u64, Slot>(&arg0.slots, v0.slot);
        let v2 = if (v1.retired) {
            true
        } else if (v1.banned) {
            true
        } else {
            v1.key != 0x1::option::some<address>(arg2)
        };
        if (v2) {
            return 0x1::option::none<u64>()
        };
        let v3 = if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::has_operator(arg1, v1.operator)) {
            true
        } else {
            let v4 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator(arg1, v1.operator);
            0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator_banned(&v4)
        };
        if (v3) {
            return 0x1::option::none<u64>()
        };
        0x1::option::some<u64>(v0.slot)
    }

    public fun live_slot_count(arg0: &Directory) : u64 {
        0x1::vector::length<u64>(&arg0.live)
    }

    public fun live_slots_of(arg0: &Directory, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.per_operator, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.per_operator, arg1)
        } else {
            0
        }
    }

    public fun payout(arg0: &Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64) : address {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator(arg1, 0x2::table::borrow<u64, Slot>(&arg0.slots, arg2).operator);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator_payout(&v0)
    }

    public(friend) fun register(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: 0x1::string::String, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : u64 {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert_operator(arg1, v0);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator(arg1, v0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator_payout(&v1) != @0x0, 16);
        assert_url(&arg2);
        let v2 = if (0x2::table::contains<address, u64>(&arg0.per_operator, v0)) {
            *0x2::table::borrow<address, u64>(&arg0.per_operator, v0)
        } else {
            0
        };
        assert!(v2 < 16, 5);
        if (0x2::table::contains<address, u64>(&arg0.per_operator, v0)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.per_operator, v0) = v2 + 1;
        } else {
            0x2::table::add<address, u64>(&mut arg0.per_operator, v0, 1);
        };
        let v3 = arg0.next_slot;
        let v4 = Slot{
            operator      : v0,
            url           : arg2,
            key           : 0x1::option::none<address>(),
            retired       : false,
            banned        : false,
            registered_ms : 0x2::clock::timestamp_ms(arg4),
            seen_ms       : 0,
        };
        0x2::table::add<u64, Slot>(&mut arg0.slots, v3, v4);
        arg0.next_slot = v3 + 1;
        let v5 = SlotRegistered{
            tag      : arg0.tag,
            slot     : v3,
            operator : v0,
            url      : arg2,
        };
        0x2::event::emit_authenticated<SlotRegistered>(v5);
        v3
    }

    public(friend) fun retire(arg0: &mut Directory, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_slot_operator(arg0, arg1, arg2, arg3, arg4);
        retire_slot(arg0, arg1, 0x2::clock::timestamp_ms(arg3));
    }

    fun retire_current_key(arg0: &mut Directory, arg1: u64, arg2: u64) {
        let v0 = 0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, arg1);
        if (0x1::option::is_none<address>(&v0.key)) {
            return
        };
        let v1 = 0x1::option::extract<address>(&mut v0.key);
        let v2 = 0x2::table::borrow_mut<address, Key>(&mut arg0.keys, v1);
        if (v2.retired_ms == 0) {
            v2.retired_ms = arg2;
        };
        let v3 = KeyRetired{
            tag  : arg0.tag,
            slot : arg1,
            key  : v1,
        };
        0x2::event::emit_authenticated<KeyRetired>(v3);
    }

    fun retire_slot(arg0: &mut Directory, arg1: u64, arg2: u64) {
        assert!(!0x2::table::borrow<u64, Slot>(&arg0.slots, arg1).retired, 8);
        retire_current_key(arg0, arg1, arg2);
        0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, arg1).retired = true;
        let v0 = 0x2::table::borrow_mut<address, u64>(&mut arg0.per_operator, 0x2::table::borrow<u64, Slot>(&arg0.slots, arg1).operator);
        *v0 = *v0 - 1;
        let (v1, v2) = 0x1::vector::index_of<u64>(&arg0.live, &arg1);
        if (v1) {
            0x1::vector::remove<u64>(&mut arg0.live, v2);
        };
        let v3 = SlotRetired{
            tag  : arg0.tag,
            slot : arg1,
        };
        0x2::event::emit_authenticated<SlotRetired>(v3);
    }

    public(friend) fun revoke_image(arg0: &mut Directory, arg1: u64, arg2: &0x2::clock::Clock) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::nitro::revoke(&mut arg0.images, arg1, arg2);
        let v0 = ImageRevoked{
            tag   : arg0.tag,
            image : arg1,
        };
        0x2::event::emit_authenticated<ImageRevoked>(v0);
    }

    public(friend) fun set_ban(arg0: &mut Directory, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg1, 0x2::tx_context::sender(arg4)), 11);
        assert!(arg2 < arg0.next_slot, 6);
        0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, arg2).banned = arg3;
        let v0 = SlotBanned{
            tag    : arg0.tag,
            slot   : arg2,
            banned : arg3,
            by     : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit_authenticated<SlotBanned>(v0);
    }

    public fun slot(arg0: &Directory, arg1: u64) : Slot {
        *0x2::table::borrow<u64, Slot>(&arg0.slots, arg1)
    }

    public fun slot_banned(arg0: &Slot) : bool {
        arg0.banned
    }

    public fun slot_count(arg0: &Directory) : u64 {
        arg0.next_slot
    }

    public fun slot_key(arg0: &Slot) : 0x1::option::Option<address> {
        arg0.key
    }

    public fun slot_operator(arg0: &Slot) : address {
        arg0.operator
    }

    public fun slot_retired(arg0: &Slot) : bool {
        arg0.retired
    }

    public fun slot_seen_ms(arg0: &Slot) : u64 {
        arg0.seen_ms
    }

    public fun slot_url(arg0: &Slot) : 0x1::string::String {
        arg0.url
    }

    public fun tag(arg0: &Directory) : vector<u8> {
        arg0.tag
    }

    fun tls_key_hash_of(arg0: &0x1::option::Option<vector<u8>>) : vector<u8> {
        if (0x1::option::is_none<vector<u8>>(arg0)) {
            return b""
        };
        let v0 = *0x1::option::borrow<vector<u8>>(arg0);
        assert!(0x1::vector::is_empty<u8>(&v0) || 0x1::vector::length<u8>(&v0) == 32, 15);
        v0
    }

    public(friend) fun update_url(arg0: &mut Directory, arg1: u64, arg2: 0x1::string::String, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_slot_operator(arg0, arg1, arg3, arg4, arg5);
        assert!(!0x2::table::borrow<u64, Slot>(&arg0.slots, arg1).retired, 8);
        assert_url(&arg2);
        0x2::table::borrow_mut<u64, Slot>(&mut arg0.slots, arg1).url = arg2;
        let v0 = SlotUpdated{
            tag  : arg0.tag,
            slot : arg1,
            url  : arg2,
        };
        0x2::event::emit_authenticated<SlotUpdated>(v0);
    }

    // decompiled from Move bytecode v7
}

