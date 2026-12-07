module 0x180d94a648d97daa489f0346b88e2fddfc8a3e3e8ec32aedfdbf6769f1dc633b::meme {
    struct MEME has drop {
        dummy_field: bool,
    }

    fun init(arg0: MEME, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"7b5534da9eaeb6f8f93bb3cbd0f1516b2d53c1a67b011ffc1666b2844f832f1a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"7b5534da9eaeb6f8f93bb3cbd0f1516b2d53c1a67b011ffc1666b2844f832f1a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<MEME>(arg0, 9, 0x1::string::utf8(b"MEME"), 0x1::string::utf8(b"MEME"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/6750f42a-27e7-4d35-a51f-c30b86f7903b/20a982fcadaa1b7f1eb58cbb978cb7beb11489b830b6569e0edf8ef38b00b289.webp"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<MEME>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MEME>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

