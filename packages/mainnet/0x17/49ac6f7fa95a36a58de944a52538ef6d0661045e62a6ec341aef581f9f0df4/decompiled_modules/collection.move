module 0x1749ac6f7fa95a36a58de944a52538ef6d0661045e62a6ec341aef581f9f0df4::collection {
    struct NFT has store, key {
        id: 0x2::object::UID,
        name: vector<u8>,
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg0) == @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4, 1);
        let v0 = NFT{
            id   : 0x2::object::new(arg0),
            name : b"Arboretum TEST ONLY",
        };
        0x2::transfer::public_transfer<NFT>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

