module 0x180cc801eb3932cc50d1d42edbb265abe50e4b6aa1142146deddaf574f9968f6::tts {
    struct TTS has drop {
        dummy_field: bool,
    }

    fun init(arg0: TTS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"66747270f326bf46e2f0a4993173b8da0a6dd617ce12ec8696bd2e397d740e03")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"66747270f326bf46e2f0a4993173b8da0a6dd617ce12ec8696bd2e397d740e03"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TTS>(arg0, 9, 0x1::string::utf8(b"TTS"), 0x1::string::utf8(b"Tung Tung Sui"), 0x1::string::utf8(b"Tung tung tung sahur on sui"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/57a5b643-09ee-41b2-b331-62e6b4806eae/a0a110ef03e9a4f0daeababa168e3903e66a82e011a1d2dbf87ad0898611227c.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TTS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TTS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

