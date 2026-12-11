module 0xc09412f033a3dbead3cd54d89c6c8e6f241cf58f53743ee2dd88887cb81a2a47::quetta {
    struct QUETTA has drop {
        dummy_field: bool,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<QUETTA>, arg1: 0x2::coin::Coin<QUETTA>) {
        0x2::coin::burn<QUETTA>(arg0, arg1);
    }

    fun init(arg0: QUETTA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<QUETTA>(arg0, 6, b"QUETTA", b"QUETTA", b"[QUETTA] A 1 with 30 zeros behind it. There's a lot more where this came from. I/WE/US/MYSELF Are/am not liable for any wrongdoing or loss of funds related to this coin/token. Invest only if you are willing to lose your entire funds. With that said, GOOD LUCK getting a QUETTA QUETTAS! haha!", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://orange-neighbouring-hippopotamus-114.mypinata.cloud/ipfs/bafybeigvoqfbdb6snbmlam7r6lpzpj6evodezdkzg33tnt7t2r3crywakq")), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<QUETTA>>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<QUETTA>>(v1);
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<QUETTA>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<QUETTA>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

