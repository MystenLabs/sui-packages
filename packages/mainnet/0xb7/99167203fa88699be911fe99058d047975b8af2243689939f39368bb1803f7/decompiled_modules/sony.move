module 0xb799167203fa88699be911fe99058d047975b8af2243689939f39368bb1803f7::sony {
    struct SONY has drop {
        dummy_field: bool,
    }

    fun init(arg0: SONY, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = b"https://photos.pinksale.finance/file/pinksale-logo-upload/1796666027651-f31cfcf068839202ac94aee31deb05a4.jpg";
        let v1 = if (0x1::vector::length<u8>(&v0) > 0) {
            0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://photos.pinksale.finance/file/pinksale-logo-upload/1796666027651-f31cfcf068839202ac94aee31deb05a4.jpg"))
        } else {
            0x1::option::none<0x2::url::Url>()
        };
        let (v2, v3) = 0x2::coin::create_currency<SONY>(arg0, 9, b"SoNY", b"SoNY", b"Sony Group Corporation is a Japanese multinational conglomerate headquartered in Tokyo, founded on May 7, 1946, and recognized as one of the world's leading companies in electronics, entertainment, video games, and technology.", v1, arg1);
        let v4 = v2;
        if (30000000000000000 > 0) {
            0x2::coin::mint_and_transfer<SONY>(&mut v4, 30000000000000000, 0x2::tx_context::sender(arg1), arg1);
        };
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SONY>>(v4, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::CoinMetadata<SONY>>(v3, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v6
}

