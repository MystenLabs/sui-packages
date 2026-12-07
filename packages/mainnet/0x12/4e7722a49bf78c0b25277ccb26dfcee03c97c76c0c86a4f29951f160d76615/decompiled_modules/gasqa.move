module 0x124e7722a49bf78c0b25277ccb26dfcee03c97c76c0c86a4f29951f160d76615::gasqa {
    struct GASQA has drop {
        dummy_field: bool,
    }

    fun init(arg0: GASQA, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"5f0d6c482fbadc5021b37c1b690724a8358658b5c27452fc33dc578fce3bdc37")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"5f0d6c482fbadc5021b37c1b690724a8358658b5c27452fc33dc578fce3bdc37"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<GASQA>(arg0, 9, 0x1::string::utf8(b"GASQA"), 0x1::string::utf8(b"Blast QA do not buy"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/34539e5c-5812-4305-982f-fb527419b47c/19f436c20a30ca0f6d7dd6cd57f071f7d74289c46c32eada209ebd907d276144.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<GASQA>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<GASQA>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

