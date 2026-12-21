module 0xb86d31b8cd44ed9d8bb9ff757db09e3abb142a335fcaccd3d976231a904618d6::sgb {
    struct SGB has drop {
        dummy_field: bool,
    }

    fun init(arg0: SGB, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"536f692c201e666aa3ebf863018ef999b13d1410cbac191e0b34e5798d0869c8")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"536f692c201e666aa3ebf863018ef999b13d1410cbac191e0b34e5798d0869c8"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SGB>(arg0, 9, 0x1::string::utf8(b"SGB"), 0x1::string::utf8(b"Sui Goblins"), 0x1::string::utf8(b"First Goblin on sui"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2efc821d-5f98-44e8-a492-98c42911e129/054838a313fdd0ce794943f19e480398eed2919fb8d597eaade46b8f33d504cd.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SGB>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SGB>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

