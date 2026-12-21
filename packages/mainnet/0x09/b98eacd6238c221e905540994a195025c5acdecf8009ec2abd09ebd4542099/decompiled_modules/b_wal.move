module 0x9b98eacd6238c221e905540994a195025c5acdecf8009ec2abd09ebd4542099::b_wal {
    struct B_WAL has drop {
        dummy_field: bool,
    }

    fun init(arg0: B_WAL, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<B_WAL>(arg0, 9, b"PWN", b"PWNED-TOKEN", b"attacker bToken", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_transfer<0x2::coin::CoinMetadata<B_WAL>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<B_WAL>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

