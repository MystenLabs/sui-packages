module 0x2654c019120d769ea8a15192682e826c858871590a872306ffb55a6085dd05d2::coo {
    struct COO has drop {
        dummy_field: bool,
    }

    fun init(arg0: COO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"71ca2b46f84341ee2e7d899c696e85084e7aaae7214f47f3af6fe3a194115c24")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"71ca2b46f84341ee2e7d899c696e85084e7aaae7214f47f3af6fe3a194115c24"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<COO>(arg0, 9, 0x1::string::utf8(b"COO"), 0x1::string::utf8(b"Captain Coo"), 0x1::string::utf8(b"Captain Coo leads the flock from the trenches of Sui. Helmet on, eyes wide, beak loaded. No roadmap, no promises, just one chicken and an army that refuses to retreat. Enlist, hold the line, and never chicken out. $COO"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/17856758-a645-4f62-a24e-94a396dc2ff2/60126795d4db96760cc470b7c6801a1d347a3b3240965881864b752e6ad84fa0.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<COO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<COO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

