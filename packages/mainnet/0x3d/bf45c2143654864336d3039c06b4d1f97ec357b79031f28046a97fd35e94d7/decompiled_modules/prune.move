module 0x3dbf45c2143654864336d3039c06b4d1f97ec357b79031f28046a97fd35e94d7::prune {
    struct PRUNE has drop {
        dummy_field: bool,
    }

    fun init(arg0: PRUNE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<PRUNE>(arg0, 9, 0x1::string::utf8(b"PRUNE"), 0x1::string::utf8(b"HASH BONSAI"), 0x1::string::utf8(b"Hash Bonsai is turning blockchain gaming into a living world where AI, creativity, and on-chain battles grow together on Sui!"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/a70cf3706b073b09eb728dac79d9b913d4c0145adc0bd8bc0777c0f80ce05c48.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<PRUNE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<PRUNE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

