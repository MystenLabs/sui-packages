module 0x3a1e4bf504a151cb70aadc19f80a12722af8ef271a530de423f01c089d4b7488::jui {
    struct JUI has drop {
        dummy_field: bool,
    }

    fun init(arg0: JUI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"6492a0c21751a515bc50c6b3e4a9364e5f0d3841fc3a14f0a73ad1bee9ad87f5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"6492a0c21751a515bc50c6b3e4a9364e5f0d3841fc3a14f0a73ad1bee9ad87f5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<JUI>(arg0, 9, 0x1::string::utf8(b"JUI"), 0x1::string::utf8(b"Jui on Sui"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/5407cc7f-3323-48a1-8d37-7d294a67500c/ebe44cf279393b30c68976e775bd6cf72d209e776272e9d21c1893e35b8d8645.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<JUI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<JUI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

