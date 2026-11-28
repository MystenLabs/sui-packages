module 0x46bafcaed298af1b8756df2e9478eb19ab65aedbda9e88c61a1a98770e5ec53a::asset {
    struct ASSET has drop {
        dummy_field: bool,
    }

    struct Issued has copy, drop {
        issuer: address,
        recipient: address,
        amount: u64,
        decimals: u8,
    }

    fun init(arg0: ASSET, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(@0x4b642577815b9f62ef8acb1858ca7f025f5faf932c3b2f0c077c5927e64765eb != @0x0, 0);
        assert!(100000000000000 > 0 && 6 <= 9, 1);
        let v0 = b"https://api.a-plus.app/profile/upload/2026/11/29/obdex-icon-bec4b10b-c91b-4c35-8454-fb434eeb2c9b_20261129000336A005.png";
        let v1 = if (0x1::vector::is_empty<u8>(&v0)) {
            0x1::option::none<0x2::url::Url>()
        } else {
            0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://api.a-plus.app/profile/upload/2026/11/29/obdex-icon-bec4b10b-c91b-4c35-8454-fb434eeb2c9b_20261129000336A005.png"))
        };
        let (v2, v3) = 0x2::coin::create_currency<ASSET>(arg0, 6, b"DFG", b"fdgdg", b"dsfdsf", v1, arg1);
        let v4 = v2;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<ASSET>>(v3);
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<ASSET>>(v4);
        0x2::transfer::public_transfer<0x2::coin::Coin<ASSET>>(0x2::coin::mint<ASSET>(&mut v4, 100000000000000, arg1), @0x4b642577815b9f62ef8acb1858ca7f025f5faf932c3b2f0c077c5927e64765eb);
        let v5 = Issued{
            issuer    : 0x2::tx_context::sender(arg1),
            recipient : @0x4b642577815b9f62ef8acb1858ca7f025f5faf932c3b2f0c077c5927e64765eb,
            amount    : 100000000000000,
            decimals  : 6,
        };
        0x2::event::emit<Issued>(v5);
    }

    // decompiled from Move bytecode v7
}

