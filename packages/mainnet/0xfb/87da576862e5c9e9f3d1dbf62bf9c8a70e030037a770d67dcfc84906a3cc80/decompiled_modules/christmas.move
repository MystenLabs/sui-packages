module 0xfb87da576862e5c9e9f3d1dbf62bf9c8a70e030037a770d67dcfc84906a3cc80::christmas {
    struct CHRISTMAS has drop {
        dummy_field: bool,
    }

    fun init(arg0: CHRISTMAS, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<CHRISTMAS>(arg0, 6, 0x1::string::utf8(b"CHRISTMAS"), 0x1::string::utf8(b"Christmas"), 0x1::string::utf8(b"Happy New Year! Let's go to the gifts!"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/vdM_geOBL3fZR-KPoT9uI2Qx7zieeDYwi1DFfmHGBqQBAQBAAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<CHRISTMAS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<CHRISTMAS>>(0x2::coin_registry::finalize<CHRISTMAS>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

