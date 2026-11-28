module 0x7d8f39130911de63ec1c127c46963620b79e2b3913bbf73ce03241410b919a48::lepo {
    struct LEPO has drop {
        dummy_field: bool,
    }

    public entry fun burn(arg0: &mut 0x2::coin::TreasuryCap<LEPO>, arg1: 0x2::coin::Coin<LEPO>) {
        0x2::coin::burn<LEPO>(arg0, arg1);
    }

    public entry fun mint(arg0: &mut 0x2::coin::TreasuryCap<LEPO>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::total_supply<LEPO>(arg0) + arg1 <= 1000000000000000000, 0);
        0x2::coin::mint_and_transfer<LEPO>(arg0, arg1, arg2, arg3);
    }

    fun init(arg0: LEPO, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<LEPO>(arg0, 9, b"LEPO", b"LEPO Protocol", b"Native utility and liquidity coin of the LEPO Sui Ecosystem.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"/src/assets/images/lepo_token_icon_1795882179255.jpg")), arg1);
        let v2 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<LEPO>>(0x2::coin::mint<LEPO>(&mut v2, 100000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<LEPO>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LEPO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

