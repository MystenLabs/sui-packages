module 0x73ed25d397dcb9da9a97bfb98fb9fe88a68add7a463ff3b2e4f33752158b186d::xaum {
    struct XAUM has drop {
        dummy_field: bool,
    }

    fun init(arg0: XAUM, arg1: &mut 0x2::tx_context::TxContext) {
        0x12f20327bca5a6437be00f50c59379024170b97738becefa67da2fdb4fff7683::mtoken::create_coin<XAUM>(arg0, 9, b"MT", b"MT Test", b"Temporary test token. It has no value.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"")), true, 0, arg1);
    }

    // decompiled from Move bytecode v7
}

