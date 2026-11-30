module 0x5536a32c0ead71ae3226dfeb2663bbdb7d544e75203012104bdda1fa00a01f1f::pengoin {
    struct PENGOIN has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<PENGOIN>, arg1: 0x2::coin::Coin<PENGOIN>) {
        0x2::coin::burn<PENGOIN>(arg0, arg1);
    }

    fun init(arg0: PENGOIN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<PENGOIN>(arg0, 9, b"PENGOIN", b"PENGOIN", b"Custom SUI Token: PENGOIN", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<PENGOIN>(&mut v2, 10000000000000000, 0x2::tx_context::sender(arg1), arg1);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<PENGOIN>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<PENGOIN>>(v1);
    }

    public fun mint(arg0: &AdminCap, arg1: &mut 0x2::coin::TreasuryCap<PENGOIN>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<PENGOIN>(arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

