module 0xf155d5880a00f45cdf64b3aa6f06a9b2a94e7f44f69b90395ff916c0146a3bdd::shaz {
    struct SHAZ has drop {
        dummy_field: bool,
    }

    fun init(arg0: SHAZ, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<SHAZ>(arg0, 9, b"SHAZ", b"Shark Zone", b"Shark Zone is a launchpad-tuned meme token channeling duck squads for Lens posts, tipping, and quick raids.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://gateway.pinata.cloud/ipfs/QmQYft5WKuitbLpeTAWyXe4WPjyusrj4r2ivBjAUvetehW")), arg1);
        let v2 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<SHAZ>>(0x2::coin::mint<SHAZ>(&mut v2, 1000000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<SHAZ>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SHAZ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

