module 0x919a84db01c22b17b5320595fa2e4f14b3ccfbb8c30ecfc7a9b248e14e9bac41::prowns {
    struct PROWNS has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<PROWNS>, arg1: 0x2::coin::Coin<PROWNS>) {
        0x2::coin::burn<PROWNS>(arg0, arg1);
    }

    fun init(arg0: PROWNS, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<PROWNS>(arg0, 9, b"PROWNS", b"PROWNS", b"Custom SUI Token: PROWNS", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<PROWNS>(&mut v2, 10000000000000000, 0x2::tx_context::sender(arg1), arg1);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<PROWNS>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<PROWNS>>(v1);
    }

    public fun mint(arg0: &AdminCap, arg1: &mut 0x2::coin::TreasuryCap<PROWNS>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<PROWNS>(arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

