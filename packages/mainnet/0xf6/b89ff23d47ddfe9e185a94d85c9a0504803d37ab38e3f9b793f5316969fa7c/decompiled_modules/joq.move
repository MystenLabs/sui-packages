module 0xf6b89ff23d47ddfe9e185a94d85c9a0504803d37ab38e3f9b793f5316969fa7c::joq {
    struct JOQ has drop {
        dummy_field: bool,
    }

    fun init(arg0: JOQ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"6626da8a698e753f3c07f78f26d80b7529d8fe1e5135f84b892167545e4ee247")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"6626da8a698e753f3c07f78f26d80b7529d8fe1e5135f84b892167545e4ee247"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<JOQ>(arg0, 9, 0x1::string::utf8(b"JOQ"), 0x1::string::utf8(b"JustOneQuantum"), 0x1::string::utf8(x"4f6e652064726f702e0a4f6e65205375692e0a4f6e65205175616e74756d2e"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/7ba9bb3e-c66f-4a20-9cb1-22524b18a196/13cd382acf846dc2954b2dc92710e7761ccce2c96a6b377454caf601f66e1b68.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<JOQ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<JOQ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

