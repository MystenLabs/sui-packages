module 0xce5162247864076d3f948b2d13bac1ebfa03711bf6b2e9725b70eeb3a81a3346::bags {
    struct BAGS has drop {
        dummy_field: bool,
    }

    fun init(arg0: BAGS, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<BAGS>(arg0, 6, 0x1::string::utf8(b"BAGS"), 0x1::string::utf8(b"bags sui"), 0x1::string::utf8(b"Let's get ready to fill the bags"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/DZsfT-MeS0zaT7qDgR413L_D00fS22-ZGUyMg-CKM4MBAQB9AA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<BAGS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<BAGS>>(0x2::coin_registry::finalize<BAGS>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

