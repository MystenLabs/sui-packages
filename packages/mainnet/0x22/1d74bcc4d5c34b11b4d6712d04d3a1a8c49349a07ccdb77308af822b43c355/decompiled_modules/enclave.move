module 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave {
    struct Enclaves has key {
        id: 0x2::object::UID,
        version: 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::Min,
        dev_mode: bool,
        images: Images,
        operators: 0x2::table::Table<address, Operator>,
        nodes: 0x2::table_vec::TableVec<Node>,
        keys: 0x2::table::Table<address, Key>,
    }

    struct Images has store {
        list: 0x2::table::Table<u64, Image>,
        count: u64,
        live: vector<u64>,
    }

    struct Image has copy, drop, store {
        kind: u8,
        version: 0x1::string::String,
        pcr0: vector<u8>,
        pcr1: vector<u8>,
        pcr2: vector<u8>,
        source: 0x1::string::String,
        added_ms: u64,
        revoked_ms: u64,
        reason: 0x1::string::String,
    }

    struct Operator has copy, drop, store {
        name: 0x1::string::String,
        url: 0x1::string::String,
        payout: address,
        node_count: u64,
        banned: bool,
        ban_reason: 0x1::string::String,
        created_ms: u64,
    }

    struct Node has copy, drop, store {
        operator: address,
        kind: u8,
        url: 0x1::string::String,
        region: 0x1::string::String,
        price: u64,
        key: 0x1::option::Option<address>,
        retired: bool,
        banned: bool,
        ban_reason: 0x1::string::String,
        created_ms: u64,
        seen_ms: u64,
        purse: 0x2::object::ID,
    }

    struct VerifiedKey has copy, drop, store {
        node: u64,
    }

    struct Verified has copy, drop, store {
        key: address,
        by: 0x1::type_name::TypeName,
    }

    struct ImageTierKey has copy, drop, store {
        image: u64,
    }

    struct Key has copy, drop, store {
        node: u64,
        public_key: vector<u8>,
        image: 0x1::option::Option<u64>,
        attested_ms: u64,
        expires_ms: u64,
        retired_ms: u64,
    }

    struct ImageAdded has copy, drop {
        image: u64,
        kind: u8,
        version: 0x1::string::String,
    }

    struct ImageRevoked has copy, drop {
        image: u64,
        reason: 0x1::string::String,
    }

    struct ImageTierSet has copy, drop {
        image: u64,
        tier: u8,
    }

    struct DevModeSet has copy, drop {
        on: bool,
    }

    struct PriceCapSet has copy, drop {
        cap: u64,
    }

    struct OperatorRegistered has copy, drop {
        operator: address,
        name: 0x1::string::String,
    }

    struct OperatorPayoutSet has copy, drop {
        operator: address,
        payout: address,
    }

    struct NodeCreated has copy, drop {
        node: u64,
        operator: address,
        kind: u8,
        url: 0x1::string::String,
    }

    struct NodeRetired has copy, drop {
        node: u64,
    }

    struct NodeUpdated has copy, drop {
        node: u64,
        url: 0x1::string::String,
        region: 0x1::string::String,
        price: u64,
    }

    struct KeyRegistered has copy, drop {
        node: u64,
        key: address,
        image: 0x1::option::Option<u64>,
        expires_ms: u64,
    }

    struct KeyRetired has copy, drop {
        node: u64,
        key: address,
    }

    struct KeyTlsSet has copy, drop {
        node: u64,
        key: address,
        tls_key_hash: vector<u8>,
    }

    struct NodeBanSet has copy, drop {
        node: u64,
        banned: bool,
        reason: 0x1::string::String,
        by: address,
    }

    struct OperatorBanSet has copy, drop {
        operator: address,
        banned: bool,
        reason: 0x1::string::String,
        by: address,
    }

    struct DirectoryCreated has copy, drop, store {
        dummy_field: bool,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : Enclaves {
        let v0 = Images{
            list  : 0x2::table::new<u64, Image>(arg0),
            count : 0,
            live  : vector[],
        };
        Enclaves{
            id        : 0x2::object::new(arg0),
            version   : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::new(),
            dev_mode  : false,
            images    : v0,
            operators : 0x2::table::new<address, Operator>(arg0),
            nodes     : 0x2::table_vec::empty<Node>(arg0),
            keys      : 0x2::table::new<address, Key>(arg0),
        }
    }

    public(friend) entry fun add_image(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: u8, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x1::string::String, arg8: &0x2::clock::Clock) : u64 {
        assert_version(arg1);
        let v0 = if (arg2 == 1) {
            true
        } else if (arg2 == 2) {
            true
        } else {
            arg2 == 3
        };
        assert!(v0, 6);
        assert!(0x1::string::length(&arg3) <= 32 && 0x1::string::length(&arg7) <= 256, 16);
        assert_pcr(&arg4);
        assert_pcr(&arg5);
        assert_pcr(&arg6);
        let v1 = &mut arg1.images;
        let v2 = Image{
            kind       : arg2,
            version    : arg3,
            pcr0       : arg4,
            pcr1       : arg5,
            pcr2       : arg6,
            source     : arg7,
            added_ms   : 0x2::clock::timestamp_ms(arg8),
            revoked_ms : 0,
            reason     : 0x1::string::utf8(b""),
        };
        let v3 = push_image(v1, v2);
        let v4 = ImageAdded{
            image   : v3,
            kind    : arg2,
            version : arg3,
        };
        0x2::event::emit_authenticated<ImageAdded>(v4);
        v3
    }

    public fun approved_image(arg0: &Enclaves, arg1: u8, arg2: &0x2::nitro_attestation::NitroAttestationDocument) : 0x1::option::Option<u64> {
        if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::allows(&arg0.version)) {
            return 0x1::option::none<u64>()
        };
        find_image(arg0, arg1, arg2)
    }

    public fun assert_current(arg0: &Enclaves) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::check(&arg0.version);
    }

    fun assert_kind(arg0: u8) {
        assert!(arg0 == 1 || arg0 == 2, 6);
    }

    fun assert_node_operator(arg0: &Enclaves, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(arg1 < 0x2::table_vec::length<Node>(&arg0.nodes), 3);
        assert!(0x2::table_vec::borrow<Node>(&arg0.nodes, arg1).operator == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4), 4);
    }

    fun assert_payout(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: address, arg2: address, arg3: address, arg4: &0x2::tx_context::TxContext) {
        if (arg3 == arg2) {
            return
        };
        assert!(arg3 != @0x0, 29);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg0, arg3) && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg0, arg3), 26);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg0, arg1)) {
            assert!(arg2 == @0x0, 28);
        } else {
            assert!(0x2::tx_context::sender(arg4) == arg1, 27);
        };
    }

    fun assert_pcr(arg0: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) == 48, 7);
        let v0 = 0;
        let v1 = false;
        while (v0 < 48) {
            if (*0x1::vector::borrow<u8>(arg0, v0) != 0) {
                v1 = true;
            };
            v0 = v0 + 1;
        };
        assert!(v1, 7);
    }

    fun assert_version(arg0: &Enclaves) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::check(&arg0.version);
    }

    public fun attest(arg0: &mut Enclaves, arg1: u64, arg2: 0x2::nitro_attestation::NitroAttestationDocument, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert_node_operator(arg0, arg1, arg3, arg4, arg5);
        attest_internal(arg0, arg1, arg2, true, tls_key_hash_of(0x2::nitro_attestation::nonce(&arg2)), arg4);
    }

    public(friend) entry fun attest_dev(arg0: &mut Enclaves, arg1: u64, arg2: vector<u8>, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert!(arg0.dev_mode, 14);
        assert_node_operator(arg0, arg1, arg3, arg4, arg5);
        register_key(arg0, arg1, arg2, 0x1::option::none<u64>(), 18446744073709551615, arg4);
    }

    fun attest_internal(arg0: &mut Enclaves, arg1: u64, arg2: 0x2::nitro_attestation::NitroAttestationDocument, arg3: bool, arg4: vector<u8>, arg5: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(arg1 < 0x2::table_vec::length<Node>(&arg0.nodes), 3);
        let v0 = find_image(arg0, 0x2::table_vec::borrow<Node>(&arg0.nodes, arg1).kind, &arg2);
        assert!(0x1::option::is_some<u64>(&v0), 9);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = *0x2::nitro_attestation::timestamp(&arg2);
        assert!(v2 <= v1 + 60000 && v1 <= v2 + 600000, 12);
        assert!(0x1::option::is_some<vector<u8>>(0x2::nitro_attestation::public_key(&arg2)), 10);
        let v3 = *0x1::option::borrow<vector<u8>>(0x2::nitro_attestation::public_key(&arg2));
        if (arg3) {
            let v4 = node_binding(arg0, arg1);
            assert!(binding_matches(0x2::nitro_attestation::user_data(&arg2), &v4), 11);
        };
        register_key(arg0, arg1, v3, v0, 18446744073709551615, arg5);
        assert!(arg0.dev_mode || !0x1::vector::is_empty<u8>(&arg4), 24);
        set_tls_key_hash(arg0, arg1, key_address(&v3), arg4);
    }

    public fun binding_matches(arg0: &0x1::option::Option<vector<u8>>, arg1: &vector<u8>) : bool {
        0x1::option::is_some<vector<u8>>(arg0) && 0x1::option::borrow<vector<u8>>(arg0) == arg1
    }

    public(friend) entry fun create(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_current(arg1);
        let v0 = DirectoryCreated{dummy_field: false};
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::mark<DirectoryCreated>(arg1, v0), 21);
        0x2::transfer::share_object<Enclaves>(new(arg2));
    }

    public(friend) entry fun create_node(arg0: &mut Enclaves, arg1: u8, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u64, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : u64 {
        assert_version(arg0);
        assert_kind(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7);
        assert!(0x2::table::contains<address, Operator>(&arg0.operators, v0), 1);
        assert!(0x1::string::length(&arg2) <= 256 && 0x1::string::length(&arg3) <= 32, 16);
        let v1 = 0x2::table::borrow_mut<address, Operator>(&mut arg0.operators, v0);
        assert!(!v1.banned, 19);
        assert!(v1.node_count < 256, 17);
        assert!(arg4 == 0 || v1.payout != @0x0, 30);
        v1.node_count = v1.node_count + 1;
        let v2 = 0x2::table_vec::length<Node>(&arg0.nodes);
        let v3 = Node{
            operator   : v0,
            kind       : arg1,
            url        : arg2,
            region     : arg3,
            price      : arg4,
            key        : 0x1::option::none<address>(),
            retired    : false,
            banned     : false,
            ban_reason : 0x1::string::utf8(b""),
            created_ms : 0x2::clock::timestamp_ms(arg6),
            seen_ms    : 0,
            purse      : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::new(v0, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::kind_node(), v2, arg7),
        };
        0x2::table_vec::push_back<Node>(&mut arg0.nodes, v3);
        let v4 = NodeCreated{
            node     : v2,
            operator : v0,
            kind     : arg1,
            url      : arg2,
        };
        0x2::event::emit_authenticated<NodeCreated>(v4);
        v2
    }

    public fun dev_mode(arg0: &Enclaves) : bool {
        arg0.dev_mode
    }

    public fun document_measurement(arg0: &0x2::nitro_attestation::NitroAttestationDocument, arg1: u8) : 0x1::option::Option<vector<u8>> {
        document_pcr(arg0, arg1)
    }

    fun document_pcr(arg0: &0x2::nitro_attestation::NitroAttestationDocument, arg1: u8) : 0x1::option::Option<vector<u8>> {
        let v0 = 0x2::nitro_attestation::pcrs(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::nitro_attestation::PCREntry>(v0)) {
            if (0x2::nitro_attestation::index(0x1::vector::borrow<0x2::nitro_attestation::PCREntry>(v0, v1)) == arg1) {
                return 0x1::option::some<vector<u8>>(*0x2::nitro_attestation::value(0x1::vector::borrow<0x2::nitro_attestation::PCREntry>(v0, v1)))
            };
            v1 = v1 + 1;
        };
        0x1::option::none<vector<u8>>()
    }

    fun find_image(arg0: &Enclaves, arg1: u8, arg2: &0x2::nitro_attestation::NitroAttestationDocument) : 0x1::option::Option<u64> {
        let v0 = document_pcr(arg2, 0);
        let v1 = document_pcr(arg2, 1);
        let v2 = document_pcr(arg2, 2);
        let v3 = if (0x1::option::is_none<vector<u8>>(&v0)) {
            true
        } else if (0x1::option::is_none<vector<u8>>(&v1)) {
            true
        } else {
            0x1::option::is_none<vector<u8>>(&v2)
        };
        if (v3) {
            return 0x1::option::none<u64>()
        };
        image_of(arg0, arg1, 0x1::option::borrow<vector<u8>>(&v0), 0x1::option::borrow<vector<u8>>(&v1), 0x1::option::borrow<vector<u8>>(&v2))
    }

    public fun has_key(arg0: &Enclaves, arg1: address) : bool {
        0x2::table::contains<address, Key>(&arg0.keys, arg1)
    }

    public fun has_operator(arg0: &Enclaves, arg1: address) : bool {
        0x2::table::contains<address, Operator>(&arg0.operators, arg1)
    }

    public(friend) entry fun heartbeat(arg0: &mut Enclaves, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(is_current(arg0, v0), 18);
        0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, 0x2::table::borrow<address, Key>(&arg0.keys, v0).node).seen_ms = 0x2::clock::timestamp_ms(arg1);
    }

    public fun image(arg0: &Enclaves, arg1: u64) : Image {
        *0x2::table::borrow<u64, Image>(&arg0.images.list, arg1)
    }

    public fun image_count(arg0: &Enclaves) : u64 {
        arg0.images.count
    }

    public fun image_kind(arg0: &Image) : u8 {
        arg0.kind
    }

    public fun image_machine_tier(arg0: &Enclaves, arg1: u64) : u8 {
        if (arg1 >= arg0.images.count) {
            return 0
        };
        let v0 = ImageTierKey{image: arg1};
        if (0x2::dynamic_field::exists_with_type<ImageTierKey, u8>(&arg0.id, v0)) {
            return *0x2::dynamic_field::borrow<ImageTierKey, u8>(&arg0.id, v0)
        };
        if (0x2::table::borrow<u64, Image>(&arg0.images.list, arg1).pcr2 == x"726565662d70686f6e652d6174746573746174696f6e3a76310000000000000000000000000000000000000000000000") {
            2
        } else {
            1
        }
    }

    fun image_of(arg0: &Enclaves, arg1: u8, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>) : 0x1::option::Option<u64> {
        let v0 = &arg0.images;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&v0.live)) {
            let v2 = *0x1::vector::borrow<u64>(&v0.live, v1);
            let v3 = 0x2::table::borrow<u64, Image>(&v0.list, v2);
            let v4 = if (v3.kind == arg1) {
                if (&v3.pcr0 == arg2) {
                    if (&v3.pcr1 == arg3) {
                        &v3.pcr2 == arg4
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v4) {
                return 0x1::option::some<u64>(v2)
            };
            v1 = v1 + 1;
        };
        0x1::option::none<u64>()
    }

    public fun image_revoked(arg0: &Image) : bool {
        arg0.revoked_ms != 0
    }

    public fun image_version(arg0: &Image) : &0x1::string::String {
        &arg0.version
    }

    public fun is_attested(arg0: &Enclaves, arg1: address) : bool {
        0x2::table::contains<address, Key>(&arg0.keys, arg1) && 0x1::option::is_some<u64>(&0x2::table::borrow<address, Key>(&arg0.keys, arg1).image)
    }

    public fun is_current(arg0: &Enclaves, arg1: address) : bool {
        if (!0x2::table::contains<address, Key>(&arg0.keys, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<address, Key>(&arg0.keys, arg1);
        v0.retired_ms == 0 && 0x2::table_vec::borrow<Node>(&arg0.nodes, v0.node).key == 0x1::option::some<address>(arg1)
    }

    public fun is_trusted(arg0: &Enclaves, arg1: address, arg2: &0x2::clock::Clock) : bool {
        if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::allows(&arg0.version)) {
            return false
        };
        if (!is_current(arg0, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<address, Key>(&arg0.keys, arg1);
        if (0x2::clock::timestamp_ms(arg2) >= v0.expires_ms) {
            return false
        };
        let v1 = 0x2::table_vec::borrow<Node>(&arg0.nodes, v0.node);
        if (v1.retired || v1.banned) {
            return false
        };
        if (0x2::table::borrow<address, Operator>(&arg0.operators, v1.operator).banned) {
            return false
        };
        0x1::option::is_some<u64>(&v0.image) && 0x1::vector::contains<u64>(&arg0.images.live, 0x1::option::borrow<u64>(&v0.image)) || arg0.dev_mode
    }

    public fun key(arg0: &Enclaves, arg1: address) : Key {
        *0x2::table::borrow<address, Key>(&arg0.keys, arg1)
    }

    public fun key_address(arg0: &vector<u8>) : address {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 0);
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    public fun key_attested_ms(arg0: &Key) : u64 {
        arg0.attested_ms
    }

    public fun key_expires_ms(arg0: &Key) : u64 {
        arg0.expires_ms
    }

    public fun key_image(arg0: &Key) : 0x1::option::Option<u64> {
        arg0.image
    }

    public fun key_machine_tier(arg0: &Enclaves, arg1: address) : u8 {
        if (!0x2::table::contains<address, Key>(&arg0.keys, arg1)) {
            return 0
        };
        let v0 = 0x2::table::borrow<address, Key>(&arg0.keys, arg1).image;
        if (0x1::option::is_none<u64>(&v0)) {
            return 0
        };
        image_machine_tier(arg0, *0x1::option::borrow<u64>(&v0))
    }

    public fun key_node(arg0: &Key) : u64 {
        arg0.node
    }

    public fun key_public_key(arg0: &Key) : &vector<u8> {
        &arg0.public_key
    }

    public fun key_retired_ms(arg0: &Key) : u64 {
        arg0.retired_ms
    }

    public fun key_ttl_ms() : u64 {
        2592000000
    }

    public fun kind_compute() : u8 {
        1
    }

    public fun kind_intelligence() : u8 {
        2
    }

    public fun kind_workbench() : u8 {
        3
    }

    public fun max_clock_skew_ms() : u64 {
        60000
    }

    public fun max_document_age_ms() : u64 {
        600000
    }

    public fun min_version(arg0: &Enclaves) : u64 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::value(&arg0.version)
    }

    public fun node(arg0: &Enclaves, arg1: u64) : Node {
        *0x2::table_vec::borrow<Node>(&arg0.nodes, arg1)
    }

    public fun node_banned(arg0: &Node) : bool {
        arg0.banned
    }

    public fun node_binding(arg0: &Enclaves, arg1: u64) : vector<u8> {
        let v0 = b"reef-enclave:v1";
        let v1 = 0x2::object::id<Enclaves>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x2::hash::blake2b256(&v0)
    }

    public fun node_count(arg0: &Enclaves) : u64 {
        0x2::table_vec::length<Node>(&arg0.nodes)
    }

    public fun node_key(arg0: &Node) : 0x1::option::Option<address> {
        arg0.key
    }

    public fun node_kind(arg0: &Node) : u8 {
        arg0.kind
    }

    public fun node_operator(arg0: &Node) : address {
        arg0.operator
    }

    public fun node_price(arg0: &Node) : u64 {
        arg0.price
    }

    public fun node_purse(arg0: &Node) : 0x2::object::ID {
        arg0.purse
    }

    public fun node_retired(arg0: &Node) : bool {
        arg0.retired
    }

    public fun node_seen_ms(arg0: &Node) : u64 {
        arg0.seen_ms
    }

    public fun node_url(arg0: &Node) : &0x1::string::String {
        &arg0.url
    }

    public fun operator(arg0: &Enclaves, arg1: address) : Operator {
        *0x2::table::borrow<address, Operator>(&arg0.operators, arg1)
    }

    public fun operator_banned(arg0: &Operator) : bool {
        arg0.banned
    }

    public fun operator_name(arg0: &Operator) : &0x1::string::String {
        &arg0.name
    }

    public fun operator_node_count(arg0: &Operator) : u64 {
        arg0.node_count
    }

    public fun operator_payout(arg0: &Operator) : address {
        arg0.payout
    }

    public fun pcr_len() : u64 {
        48
    }

    public fun price_cap(arg0: &Enclaves) : u64 {
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, b"price_cap")) {
            *0x2::dynamic_field::borrow<vector<u8>, u64>(&arg0.id, b"price_cap")
        } else {
            0
        }
    }

    fun push_image(arg0: &mut Images, arg1: Image) : u64 {
        assert!(0x1::vector::length<u64>(&arg0.live) < 256, 17);
        let v0 = arg0.count;
        0x2::table::add<u64, Image>(&mut arg0.list, v0, arg1);
        arg0.count = v0 + 1;
        0x1::vector::push_back<u64>(&mut arg0.live, v0);
        v0
    }

    fun register_key(arg0: &mut Enclaves, arg1: u64, arg2: vector<u8>, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(arg1 < 0x2::table_vec::length<Node>(&arg0.nodes), 3);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 10);
        let v0 = key_address(&arg2);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = v1 + 2592000000;
        let v3 = v2;
        if (v2 > arg4) {
            v3 = arg4;
        };
        let v4 = 0x2::table_vec::borrow<Node>(&arg0.nodes, arg1);
        assert!(!v4.retired, 5);
        assert!(!v4.banned, 19);
        assert!(!0x2::table::borrow<address, Operator>(&arg0.operators, v4.operator).banned, 19);
        if (0x2::table::contains<address, Key>(&arg0.keys, v0)) {
            let v5 = 0x2::table::borrow_mut<address, Key>(&mut arg0.keys, v0);
            assert!(v5.node == arg1 && v5.retired_ms == 0, 13);
            v5.image = arg3;
            v5.expires_ms = v3;
        } else {
            retire_current_key(arg0, arg1, v1);
            let v6 = Key{
                node        : arg1,
                public_key  : arg2,
                image       : arg3,
                attested_ms : v1,
                expires_ms  : v3,
                retired_ms  : 0,
            };
            0x2::table::add<address, Key>(&mut arg0.keys, v0, v6);
        };
        let v7 = 0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, arg1);
        v7.key = 0x1::option::some<address>(v0);
        v7.seen_ms = v1;
        let v8 = KeyRegistered{
            node       : arg1,
            key        : v0,
            image      : arg3,
            expires_ms : v3,
        };
        0x2::event::emit_authenticated<KeyRegistered>(v8);
    }

    public(friend) entry fun register_operator(arg0: &mut Enclaves, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: address, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        assert!(!0x2::table::contains<address, Operator>(&arg0.operators, v0), 2);
        assert!(0x1::string::length(&arg1) <= 64 && 0x1::string::length(&arg2) <= 256, 16);
        assert_payout(arg4, v0, @0x0, arg3, arg6);
        let v1 = Operator{
            name       : arg1,
            url        : arg2,
            payout     : arg3,
            node_count : 0,
            banned     : false,
            ban_reason : 0x1::string::utf8(b""),
            created_ms : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::table::add<address, Operator>(&mut arg0.operators, v0, v1);
        let v2 = OperatorRegistered{
            operator : v0,
            name     : arg1,
        };
        0x2::event::emit_authenticated<OperatorRegistered>(v2);
    }

    public fun register_verified<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut Enclaves, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: u64, arg9: &0x2::clock::Clock) {
        assert_current(arg2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_attestation<T0>(arg1), 22);
        assert!(arg3 < 0x2::table_vec::length<Node>(&arg2.nodes), 3);
        let v0 = image_of(arg2, 0x2::table_vec::borrow<Node>(&arg2.nodes, arg3).kind, &arg5, &arg6, &arg7);
        assert!(0x1::option::is_some<u64>(&v0), 9);
        register_key(arg2, arg3, arg4, v0, arg8, arg9);
        let v1 = VerifiedKey{node: arg3};
        let v2 = Verified{
            key : key_address(&arg4),
            by  : 0x1::type_name::with_defining_ids<T0>(),
        };
        if (0x2::dynamic_field::exists<VerifiedKey>(&arg2.id, v1)) {
            *0x2::dynamic_field::borrow_mut<VerifiedKey, Verified>(&mut arg2.id, v1) = v2;
        } else {
            0x2::dynamic_field::add<VerifiedKey, Verified>(&mut arg2.id, v1, v2);
        };
    }

    fun retire_current_key(arg0: &mut Enclaves, arg1: u64, arg2: u64) {
        let v0 = 0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, arg1);
        if (0x1::option::is_none<address>(&v0.key)) {
            return
        };
        let v1 = 0x1::option::extract<address>(&mut v0.key);
        let v2 = 0x2::table::borrow_mut<address, Key>(&mut arg0.keys, v1);
        if (v2.retired_ms == 0) {
            v2.retired_ms = arg2;
        };
        let v3 = KeyRetired{
            node : arg1,
            key  : v1,
        };
        0x2::event::emit_authenticated<KeyRetired>(v3);
    }

    public(friend) entry fun retire_node(arg0: &mut Enclaves, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert_node_operator(arg0, arg1, arg2, arg3, arg4);
        retire_current_key(arg0, arg1, 0x2::clock::timestamp_ms(arg3));
        let v0 = 0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, arg1);
        if (!v0.retired) {
            v0.retired = true;
            let v1 = 0x2::table::borrow_mut<address, Operator>(&mut arg0.operators, v0.operator);
            if (v1.node_count > 0) {
                v1.node_count = v1.node_count - 1;
            };
            let v2 = NodeRetired{node: arg1};
            0x2::event::emit_authenticated<NodeRetired>(v2);
        };
    }

    public fun retire_verified<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut Enclaves, arg3: u64, arg4: address, arg5: &0x2::clock::Clock) {
        assert_current(arg2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_attestation<T0>(arg1), 22);
        let v0 = VerifiedKey{node: arg3};
        assert!(0x2::dynamic_field::exists<VerifiedKey>(&arg2.id, v0), 22);
        let v1 = Verified{
            key : arg4,
            by  : 0x1::type_name::with_defining_ids<T0>(),
        };
        assert!(*0x2::dynamic_field::borrow<VerifiedKey, Verified>(&arg2.id, v0) == v1, 22);
        assert!(is_current(arg2, arg4), 18);
        retire_current_key(arg2, arg3, 0x2::clock::timestamp_ms(arg5));
    }

    public(friend) entry fun revoke_image(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: u64, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        assert_version(arg1);
        let v0 = &mut arg1.images;
        assert!(arg2 < v0.count, 8);
        assert!(0x1::string::length(&arg3) <= 500, 16);
        let v1 = 0x2::table::borrow_mut<u64, Image>(&mut v0.list, arg2);
        v1.reason = arg3;
        let (v2, v3) = 0x1::vector::index_of<u64>(&v0.live, &arg2);
        if (v2) {
            v1.revoked_ms = 0x2::clock::timestamp_ms(arg4);
            0x1::vector::remove<u64>(&mut v0.live, v3);
        };
        let v4 = ImageRevoked{
            image  : arg2,
            reason : arg3,
        };
        0x2::event::emit_authenticated<ImageRevoked>(v4);
    }

    public(friend) entry fun set_dev_mode(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: bool) {
        assert_version(arg1);
        arg1.dev_mode = arg2;
        let v0 = DevModeSet{on: arg2};
        0x2::event::emit_authenticated<DevModeSet>(v0);
    }

    public fun set_image_tier(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: u64, arg3: u8) {
        assert_version(arg1);
        assert!(arg2 < arg1.images.count, 8);
        assert!(arg3 == 1 || arg3 == 2, 32);
        let v0 = ImageTierKey{image: arg2};
        if (0x2::dynamic_field::exists<ImageTierKey>(&arg1.id, v0)) {
            *0x2::dynamic_field::borrow_mut<ImageTierKey, u8>(&mut arg1.id, v0) = arg3;
        } else {
            0x2::dynamic_field::add<ImageTierKey, u8>(&mut arg1.id, v0, arg3);
        };
        let v1 = ImageTierSet{
            image : arg2,
            tier  : arg3,
        };
        0x2::event::emit_authenticated<ImageTierSet>(v1);
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: u64) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::raise(0x2::object::id<Enclaves>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_node_ban(arg0: &mut Enclaves, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: 0x1::string::String, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg1, 0x2::tx_context::sender(arg5)), 15);
        assert!(arg2 < 0x2::table_vec::length<Node>(&arg0.nodes), 3);
        assert!(0x1::string::length(&arg4) <= 500, 16);
        let v0 = 0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, arg2);
        v0.banned = arg3;
        v0.ban_reason = arg4;
        let v1 = NodeBanSet{
            node   : arg2,
            banned : arg3,
            reason : arg4,
            by     : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<NodeBanSet>(v1);
    }

    public(friend) entry fun set_operator_ban(arg0: &mut Enclaves, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: address, arg3: bool, arg4: 0x1::string::String, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg1, 0x2::tx_context::sender(arg5)), 15);
        assert!(0x2::table::contains<address, Operator>(&arg0.operators, arg2), 1);
        assert!(0x1::string::length(&arg4) <= 500, 16);
        let v0 = 0x2::table::borrow_mut<address, Operator>(&mut arg0.operators, arg2);
        v0.banned = arg3;
        v0.ban_reason = arg4;
        let v1 = OperatorBanSet{
            operator : arg2,
            banned   : arg3,
            reason   : arg4,
            by       : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<OperatorBanSet>(v1);
    }

    public(friend) entry fun set_payout_with_passkey(arg0: &mut Enclaves, arg1: address, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::object::id<Enclaves>(arg0);
        let v1 = 0x2::object::id_to_bytes(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg1));
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action(arg8, 10, v1, arg2, arg3, arg4, arg5, arg6, arg7, arg9, arg10);
        assert!(0x2::table::contains<address, Operator>(&arg0.operators, v2), 1);
        assert!(arg1 != @0x0, 29);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg8, arg1) && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg8, arg1), 26);
        let v3 = 0x2::table::borrow_mut<address, Operator>(&mut arg0.operators, v2);
        assert!(arg1 != v3.payout, 31);
        v3.payout = arg1;
        let v4 = OperatorPayoutSet{
            operator : v2,
            payout   : arg1,
        };
        0x2::event::emit_authenticated<OperatorPayoutSet>(v4);
    }

    public(friend) entry fun set_price_cap(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Enclaves, arg2: u64) {
        assert_version(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg1.id, b"price_cap")) {
            if (arg2 == 0) {
                0x2::dynamic_field::remove<vector<u8>, u64>(&mut arg1.id, b"price_cap");
            } else {
                *0x2::dynamic_field::borrow_mut<vector<u8>, u64>(&mut arg1.id, b"price_cap") = arg2;
            };
        } else if (arg2 != 0) {
            0x2::dynamic_field::add<vector<u8>, u64>(&mut arg1.id, b"price_cap", arg2);
        };
        let v0 = PriceCapSet{cap: arg2};
        0x2::event::emit<PriceCapSet>(v0);
    }

    fun set_tls_key_hash(arg0: &mut Enclaves, arg1: u64, arg2: address, arg3: vector<u8>) {
        let v0 = tls_name(arg2);
        if (0x2::dynamic_field::exists_with_type<vector<u8>, vector<u8>>(&arg0.id, v0)) {
            assert!(*0x2::dynamic_field::borrow<vector<u8>, vector<u8>>(&arg0.id, v0) == arg3, 25);
        } else {
            if (0x1::vector::is_empty<u8>(&arg3)) {
                return
            };
            0x2::dynamic_field::add<vector<u8>, vector<u8>>(&mut arg0.id, v0, arg3);
        };
        let v1 = KeyTlsSet{
            node         : arg1,
            key          : arg2,
            tls_key_hash : arg3,
        };
        0x2::event::emit_authenticated<KeyTlsSet>(v1);
    }

    public fun tier_cloud_nitro() : u8 {
        1
    }

    public fun tier_consumer_phone() : u8 {
        2
    }

    public fun tier_unknown() : u8 {
        0
    }

    public fun tls_key_hash(arg0: &Enclaves, arg1: address) : 0x1::option::Option<vector<u8>> {
        let v0 = tls_name(arg1);
        if (!0x2::dynamic_field::exists_with_type<vector<u8>, vector<u8>>(&arg0.id, v0)) {
            return 0x1::option::none<vector<u8>>()
        };
        0x1::option::some<vector<u8>>(*0x2::dynamic_field::borrow<vector<u8>, vector<u8>>(&arg0.id, v0))
    }

    public fun tls_key_hash_len() : u64 {
        32
    }

    fun tls_key_hash_of(arg0: &0x1::option::Option<vector<u8>>) : vector<u8> {
        if (0x1::option::is_none<vector<u8>>(arg0)) {
            return b""
        };
        let v0 = *0x1::option::borrow<vector<u8>>(arg0);
        assert!(0x1::vector::is_empty<u8>(&v0) || 0x1::vector::length<u8>(&v0) == 32, 23);
        v0
    }

    fun tls_name(arg0: address) : vector<u8> {
        let v0 = b"tls:";
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg0));
        v0
    }

    public(friend) entry fun update_node(arg0: &mut Enclaves, arg1: u64, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u64, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert_node_operator(arg0, arg1, arg5, arg6, arg7);
        assert!(0x1::string::length(&arg2) <= 256 && 0x1::string::length(&arg3) <= 32, 16);
        assert!(arg4 == 0 || 0x2::table::borrow<address, Operator>(&arg0.operators, 0x2::table_vec::borrow<Node>(&arg0.nodes, arg1).operator).payout != @0x0, 30);
        let v0 = 0x2::table_vec::borrow_mut<Node>(&mut arg0.nodes, arg1);
        assert!(!v0.retired, 5);
        v0.url = arg2;
        v0.region = arg3;
        v0.price = arg4;
        let v1 = NodeUpdated{
            node   : arg1,
            url    : arg2,
            region : arg3,
            price  : arg4,
        };
        0x2::event::emit_authenticated<NodeUpdated>(v1);
    }

    public(friend) entry fun update_operator(arg0: &mut Enclaves, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: address, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        assert!(0x2::table::contains<address, Operator>(&arg0.operators, v0), 1);
        assert!(0x1::string::length(&arg1) <= 64 && 0x1::string::length(&arg2) <= 256, 16);
        assert_payout(arg4, v0, 0x2::table::borrow<address, Operator>(&arg0.operators, v0).payout, arg3, arg6);
        let v1 = 0x2::table::borrow_mut<address, Operator>(&mut arg0.operators, v0);
        v1.name = arg1;
        v1.url = arg2;
        v1.payout = arg3;
    }

    // decompiled from Move bytecode v7
}

