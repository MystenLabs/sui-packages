module 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry {
    struct REGISTRY has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct BadgeRegistry has key {
        id: 0x2::object::UID,
        domain: address,
        minted: 0x2::table::Table<address, u8>,
        keys: 0x2::vec_set::VecSet<vector<u8>>,
        climber_minted: u64,
        summit_minted: u64,
        paused: bool,
        version: u64,
    }

    struct BadgeMinted has copy, drop {
        badge: 0x2::object::ID,
        owner: address,
        kind: u8,
        number: u64,
    }

    struct KeyAdded has copy, drop {
        key: vector<u8>,
    }

    struct KeyRemoved has copy, drop {
        key: vector<u8>,
    }

    struct MintingPaused has copy, drop {
        dummy_field: bool,
    }

    struct MintingResumed has copy, drop {
        dummy_field: bool,
    }

    public(friend) fun claim(arg0: &mut BadgeRegistry, arg1: u8, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (u64, u64) {
        assert!(arg0.version == 1, 13906835394115534871);
        assert!(!arg0.paused, 13906835406999388167);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 <= arg3, 13906835428474355721);
        assert!(arg3 - v0 <= 600000, 13906835437065338905);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = note(arg0, arg1, v1, arg3);
        assert!(accepts(arg0, &arg2, &v2), 13906835475719127051);
        let v3 = if (arg1 == 1) {
            1
        } else {
            2
        };
        if (!0x2::table::contains<address, u8>(&arg0.minted, v1)) {
            0x2::table::add<address, u8>(&mut arg0.minted, v1, 0);
        };
        let v4 = 0x2::table::borrow_mut<address, u8>(&mut arg0.minted, v1);
        assert!(*v4 & v3 == 0, 13906835505784029197);
        *v4 = *v4 | v3;
        let v5 = if (arg1 == 1) {
            arg0.climber_minted = arg0.climber_minted + 1;
            arg0.climber_minted
        } else {
            arg0.summit_minted = arg0.summit_minted + 1;
            arg0.summit_minted
        };
        (v5, v0)
    }

    public fun accepted_keys(arg0: &BadgeRegistry) : u64 {
        0x2::vec_set::length<vector<u8>>(&arg0.keys)
    }

    public fun accepts(arg0: &BadgeRegistry, arg1: &vector<u8>, arg2: &vector<u8>) : bool {
        let v0 = false;
        let v1 = 0x2::vec_set::keys<vector<u8>>(&arg0.keys);
        let v2 = 0;
        while (v2 < 0x1::vector::length<vector<u8>>(v1)) {
            let v3 = 0x1::vector::borrow<vector<u8>>(v1, v2);
            if (!v0 && 0x2::ed25519::ed25519_verify(arg1, v3, arg2)) {
                v0 = true;
            };
            v2 = v2 + 1;
        };
        v0
    }

    public fun accepts_key(arg0: &BadgeRegistry, arg1: &vector<u8>) : bool {
        0x2::vec_set::contains<vector<u8>>(&arg0.keys, arg1)
    }

    public fun add_key(arg0: &mut BadgeRegistry, arg1: &AdminCap, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 13906834960323444753);
        assert!(!0x2::vec_set::contains<vector<u8>>(&arg0.keys, &arg2), 13906834964618543123);
        0x2::vec_set::insert<vector<u8>>(&mut arg0.keys, arg2);
        let v0 = KeyAdded{key: arg2};
        0x2::event::emit<KeyAdded>(v0);
    }

    public(friend) fun announce(arg0: 0x2::object::ID, arg1: address, arg2: u8, arg3: u64) {
        let v0 = BadgeMinted{
            badge  : arg0,
            owner  : arg1,
            kind   : arg2,
            number : arg3,
        };
        0x2::event::emit<BadgeMinted>(v0);
    }

    public fun climber_minted(arg0: &BadgeRegistry) : u64 {
        arg0.climber_minted
    }

    public fun domain(arg0: &BadgeRegistry) : address {
        arg0.domain
    }

    public fun has_minted(arg0: &BadgeRegistry, arg1: address, arg2: u8) : bool {
        assert!(arg2 == 1 || arg2 == 2, 13906835699057688591);
        if (!0x2::table::contains<address, u8>(&arg0.minted, arg1)) {
            return false
        };
        let v0 = if (arg2 == 1) {
            1
        } else {
            2
        };
        *0x2::table::borrow<address, u8>(&arg0.minted, arg1) & v0 != 0
    }

    fun init(arg0: REGISTRY, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<REGISTRY>(arg0, arg1), 0x2::tx_context::sender(arg1));
        let v0 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg1));
        let v1 = 0x2::object::new(arg1);
        let v2 = BadgeRegistry{
            id             : v1,
            domain         : 0x2::object::uid_to_address(&v1),
            minted         : 0x2::table::new<address, u8>(arg1),
            keys           : 0x2::vec_set::empty<vector<u8>>(),
            climber_minted : 0,
            summit_minted  : 0,
            paused         : false,
            version        : 1,
        };
        0x2::transfer::share_object<BadgeRegistry>(v2);
    }

    public fun kind_climber() : u8 {
        1
    }

    public fun kind_summit() : u8 {
        2
    }

    public fun max_note_lifetime_ms() : u64 {
        600000
    }

    public fun note(arg0: &BadgeRegistry, arg1: u8, arg2: address, arg3: u64) : vector<u8> {
        assert!(arg1 == 1 || arg1 == 2, 13906835196546514959);
        let v0 = b"cosmic-jump/yeti-badge/v1";
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg0.domain));
        0x1::vector::push_back<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg2));
        0x1::vector::append<u8>(&mut v0, u64_be(arg3));
        v0
    }

    public fun note_label() : vector<u8> {
        b"cosmic-jump/yeti-badge/v1"
    }

    public fun package_version() : u64 {
        1
    }

    public fun paused(arg0: &BadgeRegistry) : bool {
        arg0.paused
    }

    public fun remove_key(arg0: &mut BadgeRegistry, arg1: &AdminCap, arg2: vector<u8>) {
        assert!(0x2::vec_set::contains<vector<u8>>(&arg0.keys, &arg2), 13906835011863314453);
        0x2::vec_set::remove<vector<u8>>(&mut arg0.keys, &arg2);
        let v0 = KeyRemoved{key: arg2};
        0x2::event::emit<KeyRemoved>(v0);
    }

    public fun set_paused(arg0: &mut BadgeRegistry, arg1: &AdminCap, arg2: bool) {
        arg0.paused = arg2;
        if (arg2) {
            let v0 = MintingPaused{dummy_field: false};
            0x2::event::emit<MintingPaused>(v0);
        } else {
            let v1 = MintingResumed{dummy_field: false};
            0x2::event::emit<MintingResumed>(v1);
        };
    }

    public fun summit_minted(arg0: &BadgeRegistry) : u64 {
        arg0.summit_minted
    }

    fun u64_be(arg0: u64) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 8) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 >> (((7 - v1) * 8) as u8) & 255) as u8));
            v1 = v1 + 1;
        };
        v0
    }

    public fun version(arg0: &BadgeRegistry) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v6
}

