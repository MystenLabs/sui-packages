module 0xc98cd484202c4077a428db6e6a36cef2c595ba99659dd11fac6df4c9c9c54e09::grinch {
    struct GRINCH has drop {
        dummy_field: bool,
    }

    fun init(arg0: GRINCH, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"656e8defa95fd7ed900e0a1e810a545e4dfbac4dce49f6c5158d0921490ae2b8")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"656e8defa95fd7ed900e0a1e810a545e4dfbac4dce49f6c5158d0921490ae2b8"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<GRINCH>(arg0, 9, 0x1::string::utf8(b"GRINCH"), 0x1::string::utf8(b"Grinch"), 0x1::string::utf8(b"Grinch the Bear of $One"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/b1bcb98b-b39c-4e44-b68b-73fe4b1c3e5f/46c0da0d584c05fbc6f35618748aa5de03e6344a726a746869decf34b4f00db7.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<GRINCH>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<GRINCH>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

