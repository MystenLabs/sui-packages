module 0x26a827fcaf0dc9285ef9eaee950ebea6cc3be5ee4876ed7b7fd96aea486584ec::goldcoin {
    struct GOLDCOIN has drop {
        dummy_field: bool,
    }

    struct InitEvent has copy, drop {
        cap_id: 0x2::object::ID,
        metadata_id: 0x2::object::ID,
    }

    fun init(arg0: GOLDCOIN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<GOLDCOIN>(arg0, 6, b"GLD", b"Goldcoin", b"Goldcoin (GLD) - Fixed 1,000,000,000 Max Supply on Sui Mainnet", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://sui.io")), arg1);
        let v2 = v0;
        0x2::coin::mint_and_transfer<GOLDCOIN>(&mut v2, 1000000000000000, 0x2::tx_context::sender(arg1), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<GOLDCOIN>>(v1);
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<GOLDCOIN>>(v2);
    }

    // decompiled from Move bytecode v6
}

