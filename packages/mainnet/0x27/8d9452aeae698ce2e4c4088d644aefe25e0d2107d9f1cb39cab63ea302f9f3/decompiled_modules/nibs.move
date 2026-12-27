module 0x278d9452aeae698ce2e4c4088d644aefe25e0d2107d9f1cb39cab63ea302f9f3::nibs {
    struct NIBS has drop {
        dummy_field: bool,
    }

    fun init(arg0: NIBS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"dfe2fd8280c1e50b8a846b8da6a3c0c4d40ff858ded3fb6b436d41b23ae1ab60")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"dfe2fd8280c1e50b8a846b8da6a3c0c4d40ff858ded3fb6b436d41b23ae1ab60"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<NIBS>(arg0, 9, 0x1::string::utf8(b"NIBS"), 0x1::string::utf8(b"Nibs"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/4a7bd6b8-e89c-4861-804a-0c3c54a41eea/e9c83a1c7b61da09a88fd0710a9c74015d3da3133f9c3713635f06a1d127bbd0.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<NIBS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<NIBS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

