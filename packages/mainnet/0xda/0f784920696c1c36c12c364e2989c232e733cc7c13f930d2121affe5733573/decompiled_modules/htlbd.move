module 0xda0f784920696c1c36c12c364e2989c232e733cc7c13f930d2121affe5733573::htlbd {
    struct HTLBD has drop {
        dummy_field: bool,
    }

    fun init(arg0: HTLBD, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<HTLBD>(arg0, 6, b"HTLBD", b"ht_long_beta_decay", b"short soxl/soxs and rebalance", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://aftermath.finance/coins/perpetuals/default.svg")), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<HTLBD>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<HTLBD>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

