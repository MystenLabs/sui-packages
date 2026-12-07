module 0xa11d39a090bc74e50497938ba92b5580d7a678560845486f729b677213e84152::ostrich {
    struct OSTRICH has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<OSTRICH>, arg1: 0x2::coin::Coin<OSTRICH>) {
        0x2::coin::burn<OSTRICH>(arg0, arg1);
    }

    fun init(arg0: OSTRICH, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<OSTRICH>(arg0, 9, b"OSTRICH", b"OSTRICH", b"Custom SUI Token: OSTRICH", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<OSTRICH>(&mut v2, 10000000000000000, 0x2::tx_context::sender(arg1), arg1);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<OSTRICH>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<OSTRICH>>(v1);
    }

    public fun mint(arg0: &AdminCap, arg1: &mut 0x2::coin::TreasuryCap<OSTRICH>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<OSTRICH>(arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

