module 0x75f416c1f1647426a6571cc21762510ce8063fdd7f8408f0d9e0db8b639d92fc::test {
    struct TEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: TEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<TEST>(arg0, 9, 0x1::string::utf8(b"TEST"), 0x1::string::utf8(b"Blast Test Presale"), 0x1::string::utf8(b"Internal Blast test presale. Not a real project: do not buy. Allowlist of one test wallet."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/060ea2a1999cea8aac3aeabfb4a58074bbf83a713f28c273a78202541a8bdd32.webp"), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TEST>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<TEST>>(0x2::coin_registry::finalize<TEST>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<TEST>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

