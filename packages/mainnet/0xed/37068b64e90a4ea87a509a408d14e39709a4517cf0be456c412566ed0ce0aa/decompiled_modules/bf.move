module 0xed37068b64e90a4ea87a509a408d14e39709a4517cf0be456c412566ed0ce0aa::bf {
    struct BF has drop {
        dummy_field: bool,
    }

    fun init(arg0: BF, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<BF>(arg0, 6, b"BF", b"Black Fatigue", b"Black Fatigue ($BF) is the decentralized culture-war monument and viral token born from collective exhaustion. If this can be tolerated, what cannot be? Powering uncensored synthetic cinema on SynTube and the RMBT ecosystem.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://blackfatigue.rmbt.to/bf_logo.png")), arg1);
        let v2 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<BF>>(0x2::coin::mint<BF>(&mut v2, 10000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<BF>>(v1);
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<BF>>(v2);
    }

    // decompiled from Move bytecode v7
}

