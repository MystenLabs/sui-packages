module 0xd274e40e8f5a11748ffa90514c9b7793ea7961a2b58d0cc42b3c9f655e24de26::ninja {
    struct NINJA has drop {
        dummy_field: bool,
    }

    fun init(arg0: NINJA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<NINJA>(arg0, 6, 0x1::string::utf8(b"NINJA"), 0x1::string::utf8(b"The Great Ninja"), 0x1::string::utf8(b"The great ninja has returned"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/miLvbwhYBQtR4brlluBJ0dmSn79cxD4pvRjpbpY5tycBAQArAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<NINJA>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<NINJA>>(0x2::coin_registry::finalize<NINJA>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

