module 0x54460b5d974626cbde7689bff6dea82be8fa62a818b35154515ea082ee1a9319::YourToken {
    struct YOURTOKEN has drop {
        dummy_field: bool,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<YOURTOKEN>, arg1: 0x2::coin::Coin<YOURTOKEN>) {
        0x2::coin::burn<YOURTOKEN>(arg0, arg1);
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<YOURTOKEN>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<YOURTOKEN>>(0x2::coin::mint<YOURTOKEN>(arg0, arg1, arg3), arg2);
    }

    fun init(arg0: YOURTOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<YOURTOKEN>(arg0, 6, b"YT", b"YourToken", b"Your token description", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<YOURTOKEN>>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<YOURTOKEN>>(0x2::coin::mint<YOURTOKEN>(&mut v2, 1000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<YOURTOKEN>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

