module 0x22d0414bbe6aec1e7e47143161579c415702bbb9e717c68d0a403339f4bdf01b::qloop {
    struct QLOOP has drop {
        dummy_field: bool,
    }

    fun init(arg0: QLOOP, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<QLOOP>(arg0, 6, 0x1::string::utf8(b"QLOOP"), 0x1::string::utf8(b"Q Loop"), 0x1::string::utf8(b"Guantum loop"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/okvArJJmJ0_RF4TXnH5u3cYcVZjuPc4A-gcPhuSydzIBAQAIAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<QLOOP>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<QLOOP>>(0x2::coin_registry::finalize<QLOOP>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

