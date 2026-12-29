module 0x51a90df5902b9c7c5b64d694f2a1c2d37d6d48351d278eb0371a2b13c401c2a9::mt {
    struct MT has drop {
        dummy_field: bool,
    }

    fun init(arg0: MT, arg1: &mut 0x2::tx_context::TxContext) {
        0xabc25aec91a6a7e96dcf980bdad99ae6194b63bf090784a91b40f48ae2871907::mtoken::create_coin<MT>(arg0, 9, b"MT", b"MT Test", b"Temporary test token. It has no value.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"")), true, 0, arg1);
    }

    // decompiled from Move bytecode v7
}

