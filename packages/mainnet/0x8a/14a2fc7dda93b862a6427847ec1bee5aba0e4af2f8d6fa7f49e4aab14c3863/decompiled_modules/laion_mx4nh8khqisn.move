module 0x8a14a2fc7dda93b862a6427847ec1bee5aba0e4af2f8d6fa7f49e4aab14c3863::laion_mx4nh8khqisn {
    struct LAION_MX4NH8KHQISN has drop {
        dummy_field: bool,
    }

    fun init(arg0: LAION_MX4NH8KHQISN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<LAION_MX4NH8KHQISN>(arg0, 9, b"LAION", b"LAION", x"4c41494f4e206973206275696c64696e6720746865207472757374206c6179657220666f7220746865204149206167656e742065636f6e6f6d79206f6e205375692c20666f637573696e67206f6e20646563656e7472616c697a6564206964656e746974792c2066726175642070726576656e74696f6e2c20616e64207472616e73616374696f6e2073656375726974792e0a0a496e74656c6c6967656e6365206e656564732074727573742e205472757374206e65656473204c41494f4e2e0a0af09f928a204c61756e63686564206f6e2050756d7053756920e280a22068747470733a2f2f70756d707375692e66756e", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/9MshhKhopJ2o14VQm9Z3cTcOIA7fmQtWCQbkU7E8NnQ")), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<LAION_MX4NH8KHQISN>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LAION_MX4NH8KHQISN>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v6
}

