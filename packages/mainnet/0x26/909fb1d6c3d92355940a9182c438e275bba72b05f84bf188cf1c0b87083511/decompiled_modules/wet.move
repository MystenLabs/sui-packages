module 0x26909fb1d6c3d92355940a9182c438e275bba72b05f84bf188cf1c0b87083511::wet {
    struct WET has drop {
        dummy_field: bool,
    }

    fun init(arg0: WET, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0ed2cd2a17c3f6fc1d98d1c247af44ce309795087015bc0c112502dccf4502c2")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0ed2cd2a17c3f6fc1d98d1c247af44ce309795087015bc0c112502dccf4502c2"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<WET>(arg0, 9, 0x1::string::utf8(b"WET"), 0x1::string::utf8(b"WET"), 0x1::string::utf8(b"A little blue drop in pixel shades. Stay wet on Sui. No roadmap, no promises, just good vibes and wet memes."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2012f0ee-c358-430c-bbb0-74ff21965931/bd134fd33a8b2dea8dc2f446403824283c18529b6cf8a566939e72f7a30fa7b8.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<WET>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<WET>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

