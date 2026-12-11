module 0x171342f6c764c67f1e6d4cf14defc10a07b8d149a4379827b8abe2c2089090dc::soda {
    struct SODA has drop {
        dummy_field: bool,
    }

    fun init(arg0: SODA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<SODA>(arg0, 9, 0x1::string::utf8(b"SODA"), 0x1::string::utf8(b"SODAX"), 0x1::string::utf8(b"SODAX is infrastructure for modern money. A cross-network execution and liquidity system for development across blockchain networks. SODA is its native asset, with protocol revenue directed to continued liquidity growth and programmatic token burns."), 0x1::string::utf8(b"https://www.sodax.com/brand/soda-token/soda-token-512px.png"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SODA>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<SODA>>(0x2::coin_registry::finalize<SODA>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

