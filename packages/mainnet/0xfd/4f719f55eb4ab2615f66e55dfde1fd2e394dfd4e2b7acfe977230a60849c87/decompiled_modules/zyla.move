module 0xfd4f719f55eb4ab2615f66e55dfde1fd2e394dfd4e2b7acfe977230a60849c87::zyla {
    struct ZYLA has drop {
        dummy_field: bool,
    }

    fun init(arg0: ZYLA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<ZYLA>(arg0, 6, 0x1::string::utf8(b"ZYLA"), 0x1::string::utf8(b"Zyla Coin"), 0x1::string::utf8(b"Zyla means light. Initial supply 200,000,000 ZYLA; supply is not locked yet."), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::Coin<ZYLA>>(0x2::coin::mint<ZYLA>(&mut v2, 200000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<ZYLA>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<ZYLA>>(0x2::coin_registry::finalize<ZYLA>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

