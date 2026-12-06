module 0x956464bb3c120e8cb637dc0c7f502583797ab999a9bd90374bf6d1cdb7eafc1b::zero {
    struct ZERO has drop {
        dummy_field: bool,
    }

    fun init(arg0: ZERO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"ff05d3be3cf37c17ad80cbf4da5bcc2b8b78258b9d57ce44e405f0ee07f167e2")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"ff05d3be3cf37c17ad80cbf4da5bcc2b8b78258b9d57ce44e405f0ee07f167e2"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<ZERO>(arg0, 9, 0x1::string::utf8(b"ZERO"), 0x1::string::utf8(b"ZERO"), 0x1::string::utf8(b"000"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1b265dc0-6507-459e-ae16-b5b0ac300002/f8b4fb2507fe14bb3d01b2d56b5b941851e57b122e40b9163b71b7ad3132723a.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<ZERO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<ZERO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

