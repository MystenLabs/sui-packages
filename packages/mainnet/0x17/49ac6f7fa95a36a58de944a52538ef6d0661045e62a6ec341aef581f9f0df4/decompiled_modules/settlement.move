module 0x1749ac6f7fa95a36a58de944a52538ef6d0661045e62a6ec341aef581f9f0df4::settlement {
    struct Registry has key {
        id: 0x2::object::UID,
        owner: address,
        start: u64,
        used: bool,
    }

    fun direct_hash(arg0: address, arg1: address, arg2: u64, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg3) == 168, 109);
        let v0 = 0x2::bcs::new(arg3);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_u64(&mut v0);
        assert!(0x2::bcs::peel_u64(&mut v0) == arg2, 109);
        let v3 = 0x2::bcs::peel_u64(&mut v0);
        let v4 = 0x2::bcs::peel_address(&mut v0);
        let v5 = 0x2::bcs::peel_address(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::peel_address(&mut v0);
        let v8 = 0x2::bcs::peel_u64(&mut v0);
        let v9 = b"TransactionData::";
        0x1::vector::append<u8>(&mut v9, x"0000050008");
        let v10 = 10000000;
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v10));
        0x1::vector::append<u8>(&mut v9, x"0101");
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&arg0));
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v2));
        0x1::vector::append<u8>(&mut v9, x"010100");
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v3));
        0x1::vector::push_back<u8>(&mut v9, 32);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v4));
        0x1::vector::append<u8>(&mut v9, x"0101");
        let v11 = @0x6;
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v11));
        0x1::vector::append<u8>(&mut v9, x"010000000000000000");
        0x1::vector::push_back<u8>(&mut v9, 0);
        let v12 = 0x1::bcs::to_bytes<vector<u8>>(&arg3);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<vector<u8>>(&v12));
        0x1::vector::append<u8>(&mut v9, x"0202000101000000");
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v1));
        let v13 = b"settlement";
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<vector<u8>>(&v13));
        let v14 = b"plant_direct";
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<vector<u8>>(&v14));
        0x1::vector::append<u8>(&mut v9, x"0107");
        let v15 = 0x1::type_name::defining_id<0x1749ac6f7fa95a36a58de944a52538ef6d0661045e62a6ec341aef581f9f0df4::collection::NFT>();
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v15));
        let v16 = b"collection";
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<vector<u8>>(&v16));
        let v17 = b"NFT";
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<vector<u8>>(&v17));
        0x1::vector::append<u8>(&mut v9, x"00050101000102000300000000010300010400");
        let v18 = 0x2::tx_context::sender(arg4);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v18));
        0x1::vector::push_back<u8>(&mut v9, 1);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v5));
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v6));
        0x1::vector::push_back<u8>(&mut v9, 32);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v7));
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<address>(&v18));
        let v19 = 0x2::tx_context::gas_price(arg4);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v19));
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v8));
        0x1::vector::push_back<u8>(&mut v9, 1);
        let v20 = 0x2::tx_context::epoch(arg4);
        0x1::vector::append<u8>(&mut v9, 0x1::bcs::to_bytes<u64>(&v20));
        0x2::hash::blake2b256(&v9)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg0) == @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4, 1);
        let v0 = Registry{
            id    : 0x2::object::new(arg0),
            owner : 0x2::tx_context::sender(arg0),
            start : 0x2::tx_context::epoch_timestamp_ms(arg0),
            used  : false,
        };
        0x2::transfer::share_object<Registry>(v0);
    }

    entry fun plant_direct<T0: store + key>(arg0: &mut Registry, arg1: T0, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x2::clock::Clock, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg0.owner && !arg0.used, 2);
        assert!(0x1::type_name::with_defining_ids<T0>() == 0x1::type_name::with_defining_ids<0x1749ac6f7fa95a36a58de944a52538ef6d0661045e62a6ec341aef581f9f0df4::collection::NFT>(), 3);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == 10000000 && 0x2::clock::timestamp_ms(arg3) < arg0.start + 604800000, 4);
        assert!(direct_hash(0x2::object::id_address<Registry>(arg0), 0x2::object::id_address<T0>(&arg1), 1, arg4, arg5) == *0x2::tx_context::digest(arg5), 109);
        arg0.used = true;
        0x2::transfer::public_transfer<T0>(arg1, 0x2::tx_context::sender(arg5));
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg2, 0x2::tx_context::sender(arg5));
    }

    // decompiled from Move bytecode v7
}

