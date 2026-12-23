module 0xf42154fb8cbc8d76644833d4915155071346723e68f40064471674ebbf3cb929::ll {
    struct LL has drop {
        dummy_field: bool,
    }

    fun init(arg0: LL, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<LL>(arg0, 9, 0x1::string::utf8(b"LL"), 0x1::string::utf8(b"La island"), 0x1::string::utf8(b"La island Token gaming project"), 0x1::string::utf8(b"https://wallet.laisland.app/ll.png"), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LL>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<LL>>(0x2::coin_registry::finalize<LL>(v0, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::Coin<LL>>(0x2::coin::mint<LL>(&mut v2, 21000000000000000, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

