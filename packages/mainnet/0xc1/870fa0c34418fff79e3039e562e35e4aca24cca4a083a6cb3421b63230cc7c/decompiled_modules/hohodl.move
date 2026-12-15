module 0xc1870fa0c34418fff79e3039e562e35e4aca24cca4a083a6cb3421b63230cc7c::hohodl {
    struct HOHODL has drop {
        dummy_field: bool,
    }

    fun init(arg0: HOHODL, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"c5eb2b528a5aa64bae38bb57439c30799fd5f2a5010b8987f6de0c41ba90374a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"c5eb2b528a5aa64bae38bb57439c30799fd5f2a5010b8987f6de0c41ba90374a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HOHODL>(arg0, 6, 0x1::string::utf8(b"HOHODL"), 0x1::string::utf8(b"HO HO HODL"), 0x1::string::utf8(x"4e6f20727573682c206e6f20737472657373e280946a7573742073746561647920636c696d627320746f20746865206d6f6f6e207468697320686f6c6964617920736561736f6e2e205768696c652065766572796f6e6520656c73652069732063686173696e6720666173742070756d70732c205375692053616e74612069732074616b696e6720746865207363656e696320726f7574652c206c6f6164696e672075702074686520736c65696768207769746820677265656e2063616e646c657320616e6420686f6c696461792063686565722e20536974206261636b2c207374617920636f6d66792c20616e6420486f20486f20484f444c2e20f09f8e85f09f92a7f09f9a80"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/7a5e0b2f-add2-47f9-8602-49f7e3289e51/771fc512dc6a5ca9dc2e374f015373afca7d00d1b2e1d8cd2e07089bf0b7a829.webp"), v0, true, 50, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HOHODL>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HOHODL>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

