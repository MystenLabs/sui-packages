module 0x9334ab187b159fe1e46768eb155859b17e419dbebacbb0d5b52b48f6afb7669f::mt {
    struct MT has drop {
        dummy_field: bool,
    }

    fun init(arg0: MT, arg1: &mut 0x2::tx_context::TxContext) {
        0x699732fb5e137f96b7066ffc86a8795f5d46f2bb245a6e35e3366c00ed281f01::mtoken::create_coin<MT>(arg0, 9, b"MT", b"MT Test", b"Temporary test token. It has no value.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"")), true, 0, arg1);
    }

    // decompiled from Move bytecode v7
}

