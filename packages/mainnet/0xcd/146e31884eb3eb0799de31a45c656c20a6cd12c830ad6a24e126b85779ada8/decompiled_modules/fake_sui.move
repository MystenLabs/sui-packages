module 0xcd146e31884eb3eb0799de31a45c656c20a6cd12c830ad6a24e126b85779ada8::fake_sui {
    struct FAKE_SUI has drop {
        dummy_field: bool,
    }

    fun init(arg0: FAKE_SUI, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<FAKE_SUI>(arg0, 9, b"SUI", b"Sui", b"fake", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<FAKE_SUI>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<FAKE_SUI>>(v0, 0x2::tx_context::sender(arg1));
    }

    public entry fun mint(arg0: &mut 0x2::coin::TreasuryCap<FAKE_SUI>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<FAKE_SUI>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

