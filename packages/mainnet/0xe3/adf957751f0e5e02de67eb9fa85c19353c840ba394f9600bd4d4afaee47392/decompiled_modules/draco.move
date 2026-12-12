module 0xe3adf957751f0e5e02de67eb9fa85c19353c840ba394f9600bd4d4afaee47392::draco {
    struct DRACO has drop {
        dummy_field: bool,
    }

    fun init(arg0: DRACO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"443b2360e2c5169755d416ce0791cee1f154b5c380feedfef483a7716ef25c0a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<DRACO>(arg0, 9, 0x1::string::utf8(b"DRACO"), 0x1::string::utf8(b"Draco"), 0x1::string::utf8(b"Twitter Telegram & website coming"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/c17ce9bf-398c-42e5-9497-06530de1f9ef/53c716844d1b2248f5911c1d0187484831767a0011ed27d4e8da676ee343d37c.webp"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<DRACO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<DRACO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

