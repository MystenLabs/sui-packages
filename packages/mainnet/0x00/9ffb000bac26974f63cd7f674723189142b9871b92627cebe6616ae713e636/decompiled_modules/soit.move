module 0x9ffb000bac26974f63cd7f674723189142b9871b92627cebe6616ae713e636::soit {
    struct SOIT has drop {
        dummy_field: bool,
    }

    fun init(arg0: SOIT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"e54dd2f281250af25f27d41cdab6dca8f97cdd14acc63ca4afd8cd7399612f5f")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"e54dd2f281250af25f27d41cdab6dca8f97cdd14acc63ca4afd8cd7399612f5f"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SOIT>(arg0, 9, 0x1::string::utf8(b"SOIT"), 0x1::string::utf8(b"SoOEE!!"), 0x1::string::utf8(b"Trust me, I'm a doctor"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/e570771d-a952-4858-8686-7319f7337de0/31afa57f317bca9a0c071a70743aac798eb15b70ebdeb5468747bb7a0aab8aef.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SOIT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SOIT>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

