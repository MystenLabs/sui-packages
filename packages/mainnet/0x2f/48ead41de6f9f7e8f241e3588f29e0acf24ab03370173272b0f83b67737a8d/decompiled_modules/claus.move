module 0x2f48ead41de6f9f7e8f241e3588f29e0acf24ab03370173272b0f83b67737a8d::claus {
    struct CLAUS has drop {
        dummy_field: bool,
    }

    fun init(arg0: CLAUS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"4f147141a27b8b5fcf8920e2bf6af030450b83d2ef8cd95e78db653fb98dfb04")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"4f147141a27b8b5fcf8920e2bf6af030450b83d2ef8cd95e78db653fb98dfb04"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<CLAUS>(arg0, 9, 0x1::string::utf8(b"CLAUS"), 0x1::string::utf8(b"SUI CLAUS"), 0x1::string::utf8(x"f09f8e852053616e746120697320636f6d696e6720746f205375692120f09f8e840a0a546865204368726973746d6173206d656d65206861732061727269766564206f6e20245355492e0af09f8e8120537072656164696e6720686f6c69646179207669626573206163726f737320746865205375692065636f73797374656d2e0a0af09f94b42024434c415553207c204368726973746d617320323032360ae29d84efb88f20486f20486f20486f2120f09f9a80"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/b9d4a7e3-60b3-4a60-8069-810a240555b5/ce6980a02f295c2ec0c40c76f1c7a12bf8f2d923e0b8e88c2ded5e7f09406f20.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<CLAUS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<CLAUS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

