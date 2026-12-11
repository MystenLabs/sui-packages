module 0xc70c89410f80af03f63f90ef2d65189f1be16433439a9e43f46b529c48182ccf::gochi {
    struct GOCHI has drop {
        dummy_field: bool,
    }

    fun init(arg0: GOCHI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"3224cd2f1b9217014aa2df9322fa4fe6325b71812190ac0738b309c29c158e6b")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"3224cd2f1b9217014aa2df9322fa4fe6325b71812190ac0738b309c29c158e6b"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<GOCHI>(arg0, 9, 0x1::string::utf8(b"GOCHI"), 0x1::string::utf8(b"Gochi"), 0x1::string::utf8(b"Axolotl lite verson gochi"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/b1ce9096-a412-4127-886d-e3710e62ad80/6905214d8d3297ac1a1ca9e831d1d62edfb49b7c7616caf5222a0dba8f406318.webp"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<GOCHI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<GOCHI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

