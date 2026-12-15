module 0xe9ac575eb854d8c1f311a7e0001f461d0e5d051ccbac53a6c3c6ac4d548605a6::qqq {
    struct QQQ has drop {
        dummy_field: bool,
    }

    fun init(arg0: QQQ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"27acefa9ea02fb260761de06a20593947a497aab6a5ec8c16ebc516f9e5b826e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"27acefa9ea02fb260761de06a20593947a497aab6a5ec8c16ebc516f9e5b826e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<QQQ>(arg0, 9, 0x1::string::utf8(b"QQQ"), 0x1::string::utf8(b"Quantum Sui"), 0x1::string::utf8(b"QQQ Trands"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1dc11c5a-4734-4acd-95c4-d3a1b62f39e9/932c33d037e455b779510b0ca695a785a6c6e7aa40301df6c5b3ad1842ea8691.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<QQQ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<QQQ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

