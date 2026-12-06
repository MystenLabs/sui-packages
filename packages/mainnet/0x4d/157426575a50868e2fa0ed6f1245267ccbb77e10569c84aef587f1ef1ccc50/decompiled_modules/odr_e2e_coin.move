module 0x4d157426575a50868e2fa0ed6f1245267ccbb77e10569c84aef587f1ef1ccc50::odr_e2e_coin {
    struct ODR_E2E_COIN has drop {
        dummy_field: bool,
    }

    fun init(arg0: ODR_E2E_COIN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<ODR_E2E_COIN>(arg0, 9, b"ODR", b"ODR E2E", b"Unpriced bar-exam test coin", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<ODR_E2E_COIN>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<ODR_E2E_COIN>>(v0, 0x2::tx_context::sender(arg1));
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<ODR_E2E_COIN>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<ODR_E2E_COIN>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

