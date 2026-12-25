module 0x11b161d5afb3bfd7975994b2651388de6bc9c12f4a8d85631b99aee368965a8f::mctest {
    struct MCTEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: MCTEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<MCTEST>(arg0, 6, 0x1::string::utf8(b"MCTEST"), 0x1::string::utf8(b"Multichain team test"), 0x1::string::utf8(b"POPULAR team test of the multichain launch. Not for trading, do not buy."), 0x1::string::utf8(b""), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<MCTEST>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<MCTEST>>(0x2::coin_registry::finalize<MCTEST>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

