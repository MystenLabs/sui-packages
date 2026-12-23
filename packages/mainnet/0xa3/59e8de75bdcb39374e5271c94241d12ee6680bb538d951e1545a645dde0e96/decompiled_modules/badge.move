module 0xa359e8de75bdcb39374e5271c94241d12ee6680bb538d951e1545a645dde0e96::badge {
    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct Badge has key {
        id: 0x2::object::UID,
        race_id: vector<u8>,
        state_hash: vector<u8>,
        track_id: vector<u8>,
        position: u8,
        recipient: address,
        minted_at_ms: u64,
    }

    struct MintKey has copy, drop, store {
        recipient: address,
        race_id: vector<u8>,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        server_pubkey: vector<u8>,
        minted: 0x2::table::Table<MintKey, bool>,
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        make_registry(arg0);
    }

    fun make_registry(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id            : 0x2::object::new(arg0),
            server_pubkey : 0x1::vector::empty<u8>(),
            minted        : 0x2::table::new<MintKey, bool>(arg0),
        };
        0x2::transfer::share_object<Registry>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    fun message(arg0: address, arg1: &vector<u8>, arg2: &vector<u8>, arg3: address, arg4: &vector<u8>, arg5: u8, arg6: u64) : vector<u8> {
        let v0 = b"SUIKART_V1";
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg0));
        let v1 = &mut v0;
        push_len(v1, 0x1::vector::length<u8>(arg1));
        0x1::vector::append<u8>(&mut v0, *arg1);
        0x1::vector::append<u8>(&mut v0, *arg2);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg3));
        let v2 = &mut v0;
        push_len(v2, 0x1::vector::length<u8>(arg4));
        0x1::vector::append<u8>(&mut v0, *arg4);
        0x1::vector::push_back<u8>(&mut v0, arg5);
        let v3 = &mut v0;
        push_len(v3, arg6);
        v0
    }

    public entry fun mint(arg0: &mut Registry, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: u8, arg5: vector<u8>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 3);
        assert!(0x1::vector::length<u8>(&arg1) > 0, 3);
        assert!(0x1::vector::length<u8>(&arg3) > 0, 3);
        assert!(arg6 > 0x2::clock::timestamp_ms(arg7), 3);
        assert!(0x1::vector::length<u8>(&arg0.server_pubkey) == 32, 4);
        assert!(0x1::vector::length<u8>(&arg5) == 64, 1);
        let v0 = 0x2::tx_context::sender(arg8);
        let v1 = MintKey{
            recipient : v0,
            race_id   : arg1,
        };
        assert!(!0x2::table::contains<MintKey, bool>(&arg0.minted, v1), 2);
        let v2 = message(0x2::object::id_address<Registry>(arg0), &arg1, &arg2, v0, &arg3, arg4, arg6);
        assert!(0x2::ed25519::ed25519_verify(&arg5, &arg0.server_pubkey, &v2), 1);
        let v3 = Badge{
            id           : 0x2::object::new(arg8),
            race_id      : arg1,
            state_hash   : arg2,
            track_id     : arg3,
            position     : arg4,
            recipient    : v0,
            minted_at_ms : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::table::add<MintKey, bool>(&mut arg0.minted, v1, true);
        0x2::transfer::transfer<Badge>(v3, v0);
    }

    fun push_len(arg0: &mut vector<u8>, arg1: u64) {
        let v0 = 0;
        while (v0 < 8) {
            0x1::vector::push_back<u8>(arg0, ((arg1 >> v0 * 8 & 255) as u8));
            v0 = v0 + 1;
        };
    }

    public entry fun set_server_pubkey(arg0: &AdminCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 1);
        arg1.server_pubkey = arg2;
    }

    // decompiled from Move bytecode v7
}

