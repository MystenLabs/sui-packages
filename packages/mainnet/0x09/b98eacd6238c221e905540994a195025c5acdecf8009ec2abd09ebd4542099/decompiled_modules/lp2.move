module 0x9b98eacd6238c221e905540994a195025c5acdecf8009ec2abd09ebd4542099::lp2 {
    struct LP2 has drop {
        dummy_field: bool,
    }

    fun init(arg0: LP2, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<LP2>(arg0, 9, b"LP2", b"LP Token 2", b"", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_transfer<0x2::coin::CoinMetadata<LP2>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LP2>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

