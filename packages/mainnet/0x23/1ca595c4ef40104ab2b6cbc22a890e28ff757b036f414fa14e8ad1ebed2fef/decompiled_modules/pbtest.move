module 0x231ca595c4ef40104ab2b6cbc22a890e28ff757b036f414fa14e8ad1ebed2fef::pbtest {
    struct PBTEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: PBTEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<PBTEST>(arg0, 6, 0x1::string::utf8(b"PBTEST"), 0x1::string::utf8(b"POPULAR Bridge Test"), 0x1::string::utf8(b"Test token for POPULAR bridge checks. No value."), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::Coin<PBTEST>>(0x2::coin::mint<PBTEST>(&mut v2, 1000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<PBTEST>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<PBTEST>>(0x2::coin_registry::finalize<PBTEST>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

