module 0x55adffc1abc1cf59261c109bc80ae40ce6b50157a5230c6fb44674294101ba18::gmgm {
    struct GMGM has drop {
        dummy_field: bool,
    }

    fun init(arg0: GMGM, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<GMGM>(arg0, 6, 0x1::string::utf8(b"GMGM"), 0x1::string::utf8(b"Gm Gm"), 0x1::string::utf8(b"GmGm sui"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/fje3C24DXXjBuqI45i9M634XCqQfV4Bwa495vdDQVtUBAQANAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<GMGM>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<GMGM>>(0x2::coin_registry::finalize<GMGM>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

