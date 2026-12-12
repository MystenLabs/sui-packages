module 0x82d8c766eddb1d8ad50105e067e43914bf7ab9c753a526e70d11605d2623b187::qtm {
    struct QTM has drop {
        dummy_field: bool,
    }

    fun init(arg0: QTM, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<QTM>(arg0, 9, 0x1::string::utf8(b"QTM"), 0x1::string::utf8(b"QTM SUI"), 0x1::string::utf8(b"X Telegram & website coming"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/c223c5e3-77f2-4730-a61a-03fb7182fe3f/932c33d037e455b779510b0ca695a785d22c297394600e4df7e789b72e325498.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<QTM>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<QTM>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

