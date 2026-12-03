module 0x6f3be587ab316db059ecbaf3a5239dc61064657804030614284b4d2cf60ee281::olol {
    struct OLOL has drop {
        dummy_field: bool,
    }

    fun init(arg0: OLOL, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<OLOL>(arg0, 9, 0x1::string::utf8(b"OLOL"), 0x1::string::utf8(b"aa"), 0x1::string::utf8(b"asda"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1e7052d764a2bb9175b4d1781624a0b671033c1bd748578ab6fef57b2d96cf98.webp"), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<OLOL>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<OLOL>>(0x2::coin_registry::finalize<OLOL>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<OLOL>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

