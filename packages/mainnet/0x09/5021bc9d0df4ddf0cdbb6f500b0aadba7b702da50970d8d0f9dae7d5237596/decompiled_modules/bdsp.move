module 0x95021bc9d0df4ddf0cdbb6f500b0aadba7b702da50970d8d0f9dae7d5237596::bdsp {
    struct BDSP has drop {
        dummy_field: bool,
    }

    fun init(arg0: BDSP, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"f0fba0a89adf29ba51c5240fcfb7197f714b56ae2973af304eb01d281779d585")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"f0fba0a89adf29ba51c5240fcfb7197f714b56ae2973af304eb01d281779d585"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<BDSP>(arg0, 9, 0x1::string::utf8(b"BDSP"), 0x1::string::utf8(b"BlastDispatch"), 0x1::string::utf8(b"BlastDispatch is building a cross-chain discovery and email campaign platform for crypto teams. Search for creators, active investors, Spaces hosts, and project teams, then turn a shortlist into a professional email campaign."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/d1b92d72e4b5d3edb5ed763415fef6ee62409092959831e879ab4d82b58135f1.webp"), v0, false, 100, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<BDSP>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<BDSP>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

