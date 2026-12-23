module 0xea2e3bb978e123bebc5c0de1f04db391525179160f7fbbffa7670aaa8dcac339::t6 {
    struct T6 has drop {
        dummy_field: bool,
    }

    fun init(arg0: T6, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<T6>(arg0, 6, 0x1::string::utf8(b"T6"), 0x1::string::utf8(b"test6"), 0x1::string::utf8(b"testing dual launch"), 0x1::string::utf8(b"https://cdn.dexscreener.com/cms/images/5fNkF_HjLz1x7Y0e?width=64&height=64&fit=crop&quality=95&format=auto"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<T6>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<T6>>(0x2::coin_registry::finalize<T6>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

