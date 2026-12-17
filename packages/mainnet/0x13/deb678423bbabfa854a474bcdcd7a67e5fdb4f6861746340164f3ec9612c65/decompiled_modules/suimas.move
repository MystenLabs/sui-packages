module 0x13deb678423bbabfa854a474bcdcd7a67e5fdb4f6861746340164f3ec9612c65::suimas {
    struct SUIMAS has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIMAS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"be947f8b4b203897990a2e007d928c397c0053cb3bff8ff4fb176f5e808b0794")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"be947f8b4b203897990a2e007d928c397c0053cb3bff8ff4fb176f5e808b0794"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SUIMAS>(arg0, 9, 0x1::string::utf8(b"SUIMAS"), 0x1::string::utf8(b"SUIMAS"), 0x1::string::utf8(b"Christmas is coming, celebrate it on SUI"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/0a26932d-8b1b-4d37-a5a7-028862eaba79/ec0db7054c9f428eb0d4ee7a25faa776ef739301edc6924f905f597620adb010.webp"), v0, true, 1000, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SUIMAS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SUIMAS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

