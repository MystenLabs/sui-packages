module 0x7ded194ff45823fa42e3814045962a161b7017b285dfde1d98bb33b00ff32724::mctest {
    struct MCTEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: MCTEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<MCTEST>(arg0, 6, 0x1::string::utf8(b"MCTEST"), 0x1::string::utf8(b"Multichain Test"), 0x1::string::utf8(b"Team test of the POPULAR multichain launch. Not an investment, do not buy."), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/CnegxjkbklN8XlOqcjbAWQQSloUcQ7CIOD5n1xWsSx8BAQAKAA"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<MCTEST>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<MCTEST>>(0x2::coin_registry::finalize<MCTEST>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

