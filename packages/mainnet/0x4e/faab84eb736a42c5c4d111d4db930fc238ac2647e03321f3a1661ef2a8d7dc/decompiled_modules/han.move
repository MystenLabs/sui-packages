module 0x4efaab84eb736a42c5c4d111d4db930fc238ac2647e03321f3a1661ef2a8d7dc::han {
    struct HAN has drop {
        dummy_field: bool,
    }

    fun init(arg0: HAN, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"39b1d86fd03ae49f2eb9b7e6cd1011ab77b5de91ac35539b95931e83f8d242ed")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"39b1d86fd03ae49f2eb9b7e6cd1011ab77b5de91ac35539b95931e83f8d242ed"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HAN>(arg0, 9, 0x1::string::utf8(b"HAN"), 0x1::string::utf8(b"Mr Han"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/59e265d3-cfed-4242-b3b4-48c77877cd53/a8f840a16df3e4b5b71a71b8351935bcd14fab9181e3dc3e98f14a72980a5eb8.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HAN>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HAN>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

