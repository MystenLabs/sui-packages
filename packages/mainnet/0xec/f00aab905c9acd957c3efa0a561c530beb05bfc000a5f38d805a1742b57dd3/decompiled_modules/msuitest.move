module 0xecf00aab905c9acd957c3efa0a561c530beb05bfc000a5f38d805a1742b57dd3::msuitest {
    struct MSUITEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: MSUITEST, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = b"";
        let v1 = if (0x1::vector::length<u8>(&v0) == 0) {
            0x1::option::none<0x2::url::Url>()
        } else {
            0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(v0))
        };
        let (v2, v3, v4) = 0x2::coin::create_regulated_currency_v2<MSUITEST>(arg0, 9, b"MSUITEST", b"MoonSol Sui Test", b"", v1, true, arg1);
        let v5 = v2;
        0x2::coin::mint_and_transfer<MSUITEST>(&mut v5, 1000000000000000, 0x2::tx_context::sender(arg1), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<MSUITEST>>(v4);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<MSUITEST>>(v5, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::DenyCapV2<MSUITEST>>(v3, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v6
}

