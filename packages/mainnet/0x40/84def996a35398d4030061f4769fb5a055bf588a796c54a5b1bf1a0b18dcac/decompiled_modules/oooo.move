module 0x4084def996a35398d4030061f4769fb5a055bf588a796c54a5b1bf1a0b18dcac::oooo {
    struct OOOO has drop {
        dummy_field: bool,
    }

    fun init(arg0: OOOO, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<OOOO>(arg0, 9, 0x1::string::utf8(b"OOOO"), 0x1::string::utf8(b"oooo"), 0x1::string::utf8(b"oooo"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/375cb4082ea6df5760ad4624a290561b89223f0a6d6684a9e4fb7324c96ec419.webp"), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<OOOO>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<OOOO>>(0x2::coin_registry::finalize<OOOO>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<OOOO>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

