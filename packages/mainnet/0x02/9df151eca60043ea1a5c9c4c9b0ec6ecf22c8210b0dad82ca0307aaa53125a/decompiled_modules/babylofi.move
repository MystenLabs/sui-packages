module 0x29df151eca60043ea1a5c9c4c9b0ec6ecf22c8210b0dad82ca0307aaa53125a::babylofi {
    struct BABYLOFI has drop {
        dummy_field: bool,
    }

    fun init(arg0: BABYLOFI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"aa7112f86f3e5e7cb8618eacd00fefe78fb36dfc1a12af87d35f6a5a5374739b")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"aa7112f86f3e5e7cb8618eacd00fefe78fb36dfc1a12af87d35f6a5a5374739b"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<BABYLOFI>(arg0, 9, 0x1::string::utf8(b"BABYLOFI"), 0x1::string::utf8(b"Baby Lofi"), 0x1::string::utf8(b"BabyLofi pair to Lofi"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/6502b97a-7c54-4e7d-b48a-c7b84ca21b82/95f9cdc77862fbebebe749e27ca7c7450b00a4e7efc7e840259aff86544259f5.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<BABYLOFI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<BABYLOFI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

