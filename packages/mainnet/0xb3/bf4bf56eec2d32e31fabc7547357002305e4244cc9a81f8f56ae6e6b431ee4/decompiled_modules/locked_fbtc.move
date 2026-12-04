module 0xb3bf4bf56eec2d32e31fabc7547357002305e4244cc9a81f8f56ae6e6b431ee4::locked_fbtc {
    struct LOCKED_FBTC has drop {
        dummy_field: bool,
    }

    public fun decimals() : u8 {
        8
    }

    fun init(arg0: LOCKED_FBTC, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x2::coin::create_regulated_currency_v2<LOCKED_FBTC>(arg0, 8, b"FBTC", b"FunctionBTC", b"FunctionBTC: Function is pioneering a new standard for Bitcoin yield, transforming BTC into a secure, composable, and institutionally trusted asset across decentralized finance. FBTC represents the first omnichain Bitcoin yield asset, enabling BTC holders to participate in structured, risk-managed yield strategies.", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://www.fxn.xyz/token-icons/fbtc.png")), true, arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<LOCKED_FBTC>>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::DenyCapV2<LOCKED_FBTC>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<LOCKED_FBTC>>(v2);
    }

    // decompiled from Move bytecode v6
}

