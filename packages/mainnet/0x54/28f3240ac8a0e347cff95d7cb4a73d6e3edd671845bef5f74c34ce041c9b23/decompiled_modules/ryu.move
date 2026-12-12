module 0x5428f3240ac8a0e347cff95d7cb4a73d6e3edd671845bef5f74c34ce041c9b23::ryu {
    struct RYU has drop {
        dummy_field: bool,
    }

    fun init(arg0: RYU, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<RYU>(arg0, 9, 0x1::string::utf8(b"RYU"), 0x1::string::utf8(b"SuiRyu"), 0x1::string::utf8(b"X Telegram & website coming"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/69241d5f-1ab5-4f4d-98c5-bcff0fa951aa/53c716844d1b2248f5911c1d0187484830395e0ab4684fe6a013c19f1473a809.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<RYU>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<RYU>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

