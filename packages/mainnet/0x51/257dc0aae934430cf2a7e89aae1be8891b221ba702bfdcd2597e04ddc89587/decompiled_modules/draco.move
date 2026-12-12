module 0x51257dc0aae934430cf2a7e89aae1be8891b221ba702bfdcd2597e04ddc89587::draco {
    struct DRACO has drop {
        dummy_field: bool,
    }

    fun init(arg0: DRACO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"9f2cb986d7a81e6594e429a41ca19b9a00acc223af4d37a37acfe8168bce1aaf")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"9f2cb986d7a81e6594e429a41ca19b9a00acc223af4d37a37acfe8168bce1aaf"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<DRACO>(arg0, 9, 0x1::string::utf8(b"DRACO"), 0x1::string::utf8(b"Draco"), 0x1::string::utf8(b"X Telegram & website coming"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/32f5a770-7bac-4a79-a024-14ede1db8191/53c716844d1b2248f5911c1d01874848248653e597836ac59f08c36166ec89f7.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<DRACO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<DRACO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

