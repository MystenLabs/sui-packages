module 0xa54f38d35cf4227da059a77c737afb12932bd49fe2cee0fffa04cda431b042e7::gay {
    struct GAY has drop {
        dummy_field: bool,
    }

    fun init(arg0: GAY, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"4d6f575475ef21532455cd6623c4af0429f8fbb2a52adc5f04b54c96b99fd3ec")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"4d6f575475ef21532455cd6623c4af0429f8fbb2a52adc5f04b54c96b99fd3ec"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<GAY>(arg0, 9, 0x1::string::utf8(b"GAY"), 0x1::string::utf8(b"Gay Chad"), 0x1::string::utf8(b"The gayest Chad on sui"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1a139965-76d8-4b13-841e-2891651f7ee6/48dd95474e89decb7c608ad236f6a9f0aa78ee17babc8f9822de8706fe56b162.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<GAY>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<GAY>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

