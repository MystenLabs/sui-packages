module 0xa63479541826581b1f2080825c90ea5dd3b72141b3c457ff76b5c98ddc778b25::suidex {
    struct SUIDEX has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIDEX, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"9e1ee327abf45eeae5773c8e7a82402ef94869c67a6ae03d773a717042c373ea")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"9e1ee327abf45eeae5773c8e7a82402ef94869c67a6ae03d773a717042c373ea"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SUIDEX>(arg0, 9, 0x1::string::utf8(b"SUIDEX"), 0x1::string::utf8(b"SuiDex"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/9e4f1753-9392-4fb0-a2b8-a479102966f6/a73526bcb606094d234bc6d728ee49365fa95e0af55fa31977f8548f259b2978.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SUIDEX>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SUIDEX>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

