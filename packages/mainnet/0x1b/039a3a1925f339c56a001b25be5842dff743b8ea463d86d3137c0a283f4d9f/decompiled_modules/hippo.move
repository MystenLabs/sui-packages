module 0x1b039a3a1925f339c56a001b25be5842dff743b8ea463d86d3137c0a283f4d9f::hippo {
    struct HIPPO has drop {
        dummy_field: bool,
    }

    fun init(arg0: HIPPO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HIPPO>(arg0, 9, 0x1::string::utf8(b"HIPPO"), 0x1::string::utf8(b"hippo"), 0x1::string::utf8(x"484950504f206973206f6e65206f6620746865207374616e646f7574206d656d65636f696e7320696e20746865205375692065636f73797374656d2c20636f6d62696e696e672061207374726f6e6720636f6d6d756e697479207769746820616e20696e646570656e64656e74206c61756e636820616e64206265636f6d696e672061207265636f676e697a61626c652073796d626f6c206f66205375692773206d656d652063756c747572652120f09fa69bf09f9299"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/489acfee97aca40f675ffc7c7e31d358bb29f9a2125a53750e92d52368ffaae3.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HIPPO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HIPPO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

