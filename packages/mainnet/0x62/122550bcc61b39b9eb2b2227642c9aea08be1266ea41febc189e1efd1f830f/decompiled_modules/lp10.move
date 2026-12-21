module 0x62122550bcc61b39b9eb2b2227642c9aea08be1266ea41febc189e1efd1f830f::lp10 {
    struct LP10 has drop {
        dummy_field: bool,
    }

    fun init(arg0: LP10, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<LP10>(arg0, 9, b"LP10", b"LP Token 10", b"", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_transfer<0x2::coin::CoinMetadata<LP10>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LP10>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

