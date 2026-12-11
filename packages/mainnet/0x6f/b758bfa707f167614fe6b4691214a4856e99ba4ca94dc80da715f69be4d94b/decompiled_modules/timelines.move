module 0x6fb758bfa707f167614fe6b4691214a4856e99ba4ca94dc80da715f69be4d94b::timelines {
    struct TIMELINES has drop {
        dummy_field: bool,
    }

    fun init(arg0: TIMELINES, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"f5d4ca6a7884ee0de64f30323a3de78c54b4eaa8d6cc1703ff4f8b4fbe340a92")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"f5d4ca6a7884ee0de64f30323a3de78c54b4eaa8d6cc1703ff4f8b4fbe340a92"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TIMELINES>(arg0, 9, 0x1::string::utf8(b"TIMELINES"), 0x1::string::utf8(b"evucexvec"), 0x1::string::utf8(b"exchange stock stock exchange"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1b9b9eb7-19f5-4c69-b8da-f07ae9d3f7f2/df642ab734a70ae971200fbfa5f08115b774006cf679a89e642d26da9c8f9498.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TIMELINES>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TIMELINES>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

