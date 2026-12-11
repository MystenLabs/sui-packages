module 0x7e2b7bc0404aed6442439cf27ef8f1d40e48ca70ed46723a1ed2f808ce5c2a5c::autobots {
    struct AUTOBOTS has drop {
        dummy_field: bool,
    }

    fun init(arg0: AUTOBOTS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"5343218834a9a37ec1b2a8fb30155c4de24fc96b2026c32f403d4020bd38a104")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"5343218834a9a37ec1b2a8fb30155c4de24fc96b2026c32f403d4020bd38a104"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<AUTOBOTS>(arg0, 9, 0x1::string::utf8(b"AUTOBOTS"), 0x1::string::utf8(b"evucexvec"), 0x1::string::utf8(b"exchange stock timelines loaded Stock exchange"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/05194c14-c713-472e-8198-409002e9769a/df642ab734a70ae971200fbfa5f08115eaaf21a15ce585aac09c65f0b8daca5f.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<AUTOBOTS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<AUTOBOTS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

