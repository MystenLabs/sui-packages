module 0xc29c524f588a5c0a5c2a10593131ece46d2bf144428f4095c0ed301aea497a48::kami {
    struct KAMI has drop {
        dummy_field: bool,
    }

    fun init(arg0: KAMI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"7dd6464eabf43654e4469d022070698ec846ef4509896ab26910206ae56f78b1")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"7dd6464eabf43654e4469d022070698ec846ef4509896ab26910206ae56f78b1"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<KAMI>(arg0, 9, 0x1::string::utf8(b"KAMI"), 0x1::string::utf8(b"kamiterminal"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/77967565-1b0a-4ebf-acc4-3d221ff975b8/e14bd333981d7b1a6feaaf543868f7b23c48f454fc515b4f8727ba192726bf07.webp"), v0, true, 1000, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<KAMI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<KAMI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

