module 0x1534bf42485eb8bf572815667d0afe6a9362c36546b9b740ab4a6e8407bb4fcb::seahorse {
    struct SEAHORSE has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<SEAHORSE>, arg1: 0x2::coin::Coin<SEAHORSE>) {
        0x2::coin::burn<SEAHORSE>(arg0, arg1);
    }

    fun init(arg0: SEAHORSE, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<SEAHORSE>(arg0, 9, b"SEAHORSE", b"SEAHORSE", b"Custom SUI Token: SEAHORSE", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<SEAHORSE>(&mut v2, 10000000000000000, 0x2::tx_context::sender(arg1), arg1);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SEAHORSE>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<SEAHORSE>>(v1);
    }

    public fun mint(arg0: &AdminCap, arg1: &mut 0x2::coin::TreasuryCap<SEAHORSE>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<SEAHORSE>(arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

