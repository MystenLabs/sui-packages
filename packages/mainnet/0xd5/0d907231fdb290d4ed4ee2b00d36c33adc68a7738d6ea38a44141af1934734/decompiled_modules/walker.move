module 0xd50d907231fdb290d4ed4ee2b00d36c33adc68a7738d6ea38a44141af1934734::walker {
    struct WALKER has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<WALKER>, arg1: 0x2::coin::Coin<WALKER>) {
        0x2::coin::burn<WALKER>(arg0, arg1);
    }

    fun init(arg0: WALKER, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<WALKER>(arg0, 9, b"WALKER", b"WALKER", b"Custom SUI Token: WALKER", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<WALKER>(&mut v2, 10000000000000000, 0x2::tx_context::sender(arg1), arg1);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<WALKER>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<WALKER>>(v1);
    }

    public fun mint(arg0: &AdminCap, arg1: &mut 0x2::coin::TreasuryCap<WALKER>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<WALKER>(arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

