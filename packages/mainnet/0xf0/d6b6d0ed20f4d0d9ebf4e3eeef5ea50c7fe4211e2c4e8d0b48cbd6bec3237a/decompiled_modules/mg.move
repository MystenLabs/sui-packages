module 0xf0d6b6d0ed20f4d0d9ebf4e3eeef5ea50c7fe4211e2c4e8d0b48cbd6bec3237a::mg {
    struct MG has drop {
        dummy_field: bool,
    }

    fun init(arg0: MG, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<MG>(arg0, 9, 0x1::string::utf8(b"MG"), 0x1::string::utf8(b"MAGIC COIN"), 0x1::string::utf8(b"THE MAGIC COIN IS HERE!"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1122765485c226efcb97c0e9986a80d99e23cccf57e098212e8d2efa457d7d8b.webp"), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MG>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<MG>>(0x2::coin_registry::finalize<MG>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<MG>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

