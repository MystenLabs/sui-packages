module 0x23fd2538ed75dc266669c21e10f8400a83677fa0ba98408dfeaaada0a14d41a8::sfrog {
    struct SFROG has drop {
        dummy_field: bool,
    }

    fun init(arg0: SFROG, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<SFROG>(arg0, 9, b"SFROG", b"SuiFrog", b"SuiFrog", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://cdn.suipump.org/icons/dd406c0523becefd6b7c718294fa9da6.png")), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<SFROG>(&mut v2, 1000000000000000, 0x2::tx_context::sender(arg1), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SFROG>>(v2, @0x0);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SFROG>>(v1);
    }

    // decompiled from Move bytecode v6
}

