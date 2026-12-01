module 0x2cd92e550c8b889b9eeb5aa8732a4f5f56bd53b7821a1baf84d8f46b6c78312e::edrill {
    struct EDRILL has drop {
        dummy_field: bool,
    }

    fun init(arg0: EDRILL, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<EDRILL>(arg0, 6, b"EDRILL", b"Elysium Drill", b"Throwaway test coin for a bridge rehearsal. No value.", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<EDRILL>>(0x2::coin::mint<EDRILL>(&mut v2, 10000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<EDRILL>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<EDRILL>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

