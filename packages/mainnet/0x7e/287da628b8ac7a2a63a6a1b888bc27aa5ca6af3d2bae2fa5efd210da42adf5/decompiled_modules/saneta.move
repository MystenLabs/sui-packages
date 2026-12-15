module 0x7e287da628b8ac7a2a63a6a1b888bc27aa5ca6af3d2bae2fa5efd210da42adf5::saneta {
    struct SANETA has drop {
        dummy_field: bool,
    }

    fun init(arg0: SANETA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<SANETA>(arg0, 6, 0x1::string::utf8(b"SANETA"), 0x1::string::utf8(b"Christmas"), 0x1::string::utf8(b"Gifts will be distributed"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/_4z354oAb0N-TCs6DL2Jz3zmAxBVw6ee3Sto68qiFR4BAQAYAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SANETA>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<SANETA>>(0x2::coin_registry::finalize<SANETA>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

