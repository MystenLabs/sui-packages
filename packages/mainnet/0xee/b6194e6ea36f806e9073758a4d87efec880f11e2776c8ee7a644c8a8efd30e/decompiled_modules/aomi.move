module 0xeeb6194e6ea36f806e9073758a4d87efec880f11e2776c8ee7a644c8a8efd30e::aomi {
    struct AOMI has drop {
        dummy_field: bool,
    }

    fun init(arg0: AOMI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"2b80b3da1098fe369f31702eaa06687fc47060494572500c7867376d356b87a8")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"2b80b3da1098fe369f31702eaa06687fc47060494572500c7867376d356b87a8"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<AOMI>(arg0, 9, 0x1::string::utf8(b"AOMI"), 0x1::string::utf8(b"Aomi Labs"), 0x1::string::utf8(b"An independent lab working at the frontier of technology and science."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/a6cd0a29-7e35-4d41-bd02-86371adfe15a/6c800af7738e3e0383f3535ed5bc72a33f8f943830369ce1f7504afacd39892a.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<AOMI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<AOMI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

