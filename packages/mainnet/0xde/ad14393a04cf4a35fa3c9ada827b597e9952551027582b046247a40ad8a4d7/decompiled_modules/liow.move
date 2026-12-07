module 0xdead14393a04cf4a35fa3c9ada827b597e9952551027582b046247a40ad8a4d7::liow {
    struct LIOW has drop {
        dummy_field: bool,
    }

    fun init(arg0: LIOW, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<LIOW>(arg0, 9, b"LIOW", b"Lion Wave", b"Lion Wave is a culture-forward meme token channeling monkey mischief for YouTube shorts, tipping, and quick raids.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://gateway.pinata.cloud/ipfs/QmReBbNnCwbnuoPEUDm1FZfhK58uoJPQRpBLUNhcsU7Qgf")), arg1);
        let v2 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<LIOW>>(0x2::coin::mint<LIOW>(&mut v2, 1000000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<LIOW>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LIOW>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

