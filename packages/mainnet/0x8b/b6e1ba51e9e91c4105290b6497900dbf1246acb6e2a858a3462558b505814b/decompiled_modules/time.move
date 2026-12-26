module 0x8bb6e1ba51e9e91c4105290b6497900dbf1246acb6e2a858a3462558b505814b::time {
    struct TIME has drop {
        dummy_field: bool,
    }

    fun init(arg0: TIME, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"26853c8660913033e329a21108884dfab528fe546648ba3e8b4c1e0f16cfade2")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"26853c8660913033e329a21108884dfab528fe546648ba3e8b4c1e0f16cfade2"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TIME>(arg0, 9, 0x1::string::utf8(b"TIME"), 0x1::string::utf8(b"Time"), 0x1::string::utf8(b"\"What is more valuable than time?\". A tokenized representation of TIME as a concept, entity, phenomenon, system, or archetype from the world."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/6467fdbe-c93e-4a15-9810-a4bf77e69fcf/8f7d50a6955deee1363fe2d6c94928cf77107a6d75fdfef889ed7dfec8cb56b0.webp"), v0, true, 100, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TIME>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TIME>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

