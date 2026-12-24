module 0x1c8eae04e8ff4aec38901c4858ddf84e5416bc6f7cd78b35044f43d34d10febf::leo {
    struct LEO has drop {
        dummy_field: bool,
    }

    fun init(arg0: LEO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"ce40263c426e4f8a7f7a0fd8b31051fc79fbc2daba326e274f7e42ab9fdde147")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"ce40263c426e4f8a7f7a0fd8b31051fc79fbc2daba326e274f7e42ab9fdde147"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<LEO>(arg0, 9, 0x1::string::utf8(b"LEO"), 0x1::string::utf8(b"Only on Blast"), 0x1::string::utf8(b"GIFS!"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/8dc283e6-8d60-44da-acdd-d458b8aec8e3/64f172101ae6c591202f70fc610c1a8641cbac993def986cdcd0b4bc806d93e8.poster.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<LEO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<LEO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

