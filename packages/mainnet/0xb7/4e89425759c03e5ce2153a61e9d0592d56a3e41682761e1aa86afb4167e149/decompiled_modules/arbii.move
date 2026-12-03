module 0xb74e89425759c03e5ce2153a61e9d0592d56a3e41682761e1aa86afb4167e149::arbii {
    struct ARBII has drop {
        dummy_field: bool,
    }

    fun init(arg0: ARBII, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<ARBII>(arg0, 9, 0x1::string::utf8(b"ARBII"), 0x1::string::utf8(b"arbi"), 0x1::string::utf8(b"arbii"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/13c0bb57c2cb88398c8f21c412613767bb9b69cfbe4dc9bccb30359bb581760f.webp"), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<ARBII>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<ARBII>>(0x2::coin_registry::finalize<ARBII>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<ARBII>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

