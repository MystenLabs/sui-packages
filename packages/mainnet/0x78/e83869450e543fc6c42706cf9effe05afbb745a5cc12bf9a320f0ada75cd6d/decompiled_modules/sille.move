module 0x78e83869450e543fc6c42706cf9effe05afbb745a5cc12bf9a320f0ada75cd6d::sille {
    struct SILLE has drop {
        dummy_field: bool,
    }

    fun init(arg0: SILLE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0296982284312ac5c34e12f6c63f3ef4ba2c30ea1f4f412c8f1ec308504ca56e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0296982284312ac5c34e12f6c63f3ef4ba2c30ea1f4f412c8f1ec308504ca56e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SILLE>(arg0, 9, 0x1::string::utf8(b"SILLE"), 0x1::string::utf8(x"53696c6cc3a9506c616e74732e636f6d"), 0x1::string::utf8(x"53696c6cc3a9206173207468657920636f6d652e2e0a0a5374617274696e67207769746820706c616e7473"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/ffbf5a5e-9187-4aea-9cd7-ece03037f8d8/2a686c3b2790936989eb6f232a235be22c54c9602e70f6d34886189064e84e9e.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SILLE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SILLE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

