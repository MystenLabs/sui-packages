module 0xe4bf2cc64d1710f4e4d4903a9d920ba6c0e8364b8c3a07e7f31dca962013859a::sui6900 {
    struct SUI6900 has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUI6900, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"26f4176f9b36647cf32a5af5d7970fccee1c799cb88b5fe3252446b2372c35c5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"26f4176f9b36647cf32a5af5d7970fccee1c799cb88b5fe3252446b2372c35c5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SUI6900>(arg0, 9, 0x1::string::utf8(b"SUI6900"), 0x1::string::utf8(b"Sui6900"), 0x1::string::utf8(b"S&P inspired"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/4a231fd1-7771-42df-81a9-db5bf778afc4/9d1fdaf2591937f17326123138d00244035ce8634667a7315051090459bbb0e6.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SUI6900>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SUI6900>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

