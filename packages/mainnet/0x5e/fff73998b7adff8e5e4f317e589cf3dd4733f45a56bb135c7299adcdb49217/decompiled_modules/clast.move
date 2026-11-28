module 0x5efff73998b7adff8e5e4f317e589cf3dd4733f45a56bb135c7299adcdb49217::clast {
    struct CLAST has drop {
        dummy_field: bool,
    }

    fun init(arg0: CLAST, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"f196862fac2614f85d69c5c99218c1af3edaaccc713c8c41dc604bd6f7238d26")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"f196862fac2614f85d69c5c99218c1af3edaaccc713c8c41dc604bd6f7238d26"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<CLAST>(arg0, 9, 0x1::string::utf8(b"CLAST"), 0x1::string::utf8(b"clast fun"), 0x1::string::utf8(b"clast coin"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/b9e5f3cf9a3797ab3bf0943a83b6658ba47a32d54b1235c36a8bef7db7637350.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<CLAST>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<CLAST>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

