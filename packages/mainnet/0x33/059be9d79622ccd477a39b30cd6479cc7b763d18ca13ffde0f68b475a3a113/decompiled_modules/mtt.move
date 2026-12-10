module 0x33059be9d79622ccd477a39b30cd6479cc7b763d18ca13ffde0f68b475a3a113::mtt {
    struct MTT has drop {
        dummy_field: bool,
    }

    fun init(arg0: MTT, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<MTT>(arg0, 9, b"MTT", b"My Test Token", b"", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"http://127.0.0.1")), arg1);
        let v2 = v0;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<MTT>>(v1);
        0x2::coin::mint_and_transfer<MTT>(&mut v2, 1000000000000000000, 0x2::tx_context::sender(arg1), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<MTT>>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<MTT>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<MTT>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

