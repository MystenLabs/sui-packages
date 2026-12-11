module 0x26e6b1a0cfcb67376a05793c2fe8212121bddfe7808967cc4e8be9aca43e30cc::qsui {
    struct QSUI has drop {
        dummy_field: bool,
    }

    fun init(arg0: QSUI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"3224cd2f1b9217014aa2df9322fa4fe6325b71812190ac0738b309c29c158e6b")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"3224cd2f1b9217014aa2df9322fa4fe6325b71812190ac0738b309c29c158e6b"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<QSUI>(arg0, 9, 0x1::string::utf8(b"QSUI"), 0x1::string::utf8(b"Quantum Sui"), 0x1::string::utf8(b"Website and Telegram  coming"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/5c15ff44-2b3a-48be-a523-0ba921b57449/932c33d037e455b779510b0ca695a785b109a809881b1ecf45f4176358bca044.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<QSUI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<QSUI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

