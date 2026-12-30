module 0x11fe2c3a9bd29edd0087a852b20d03b3180a349d249256102708974b27d17add::wtx {
    struct WTX has drop {
        dummy_field: bool,
    }

    fun init(arg0: WTX, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"2f9740bb94b1fdeca2d854b1eb89517e86b337543d0c961d5095c079b49eab44")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"2f9740bb94b1fdeca2d854b1eb89517e86b337543d0c961d5095c079b49eab44"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<WTX>(arg0, 9, 0x1::string::utf8(b"WTX"), 0x1::string::utf8(b"Wotrex"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/0cf66002-e8ed-451a-b392-0ca3a6d2e6b4/38827f6a4d2b114aade8b9c78060be7eb9b04afd60b7e62ad6ae7893cb9e92d6.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<WTX>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<WTX>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

