module 0x2449a098d31a2b7b0fad01f475d61b110c17c7bf4d1065064727e5f9d5cac5e9::dickone {
    struct DICKONE has drop {
        dummy_field: bool,
    }

    fun init(arg0: DICKONE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"27acefa9ea02fb260761de06a20593947a497aab6a5ec8c16ebc516f9e5b826e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"27acefa9ea02fb260761de06a20593947a497aab6a5ec8c16ebc516f9e5b826e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<DICKONE>(arg0, 9, 0x1::string::utf8(b"DICKONE"), 0x1::string::utf8(b"Dick one sui"), 0x1::string::utf8(b"Dick one sui"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/d1995d93-3eaf-4a67-afce-89ff3795b45b/47b1375f4b4ccf51c448e3aa0571c7b4c9fc924d01c86f54ae4cdec5f4bf0840.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<DICKONE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<DICKONE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

