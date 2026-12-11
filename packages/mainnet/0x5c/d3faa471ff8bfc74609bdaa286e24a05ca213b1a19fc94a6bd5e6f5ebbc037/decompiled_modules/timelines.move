module 0x5cd3faa471ff8bfc74609bdaa286e24a05ca213b1a19fc94a6bd5e6f5ebbc037::timelines {
    struct TIMELINES has drop {
        dummy_field: bool,
    }

    fun init(arg0: TIMELINES, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"5343218834a9a37ec1b2a8fb30155c4de24fc96b2026c32f403d4020bd38a104")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"5343218834a9a37ec1b2a8fb30155c4de24fc96b2026c32f403d4020bd38a104"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TIMELINES>(arg0, 9, 0x1::string::utf8(b"TIMELINES"), 0x1::string::utf8(b"evucexvec"), 0x1::string::utf8(b"exchange stock stock exchange"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/fffc8b8b-f779-492f-a047-988972572cf3/df642ab734a70ae971200fbfa5f08115060c1395b96aa6ffe9162fbb8586c3f2.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TIMELINES>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TIMELINES>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

