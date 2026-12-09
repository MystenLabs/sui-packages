module 0x97d4424b997e8e74efa42c6dfd3d03ccd7007a964d83a80de3cec21d464d05a7::aflp3 {
    struct AFLP3 has drop {
        dummy_field: bool,
    }

    fun init(arg0: AFLP3, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<AFLP3>(arg0, 6, b"AFLP3", b"AFLP3 AFX-576 test", b"AFLP3 LP coin", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://aftermath.finance/coins/perpetuals/default.svg")), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<AFLP3>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<AFLP3>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

