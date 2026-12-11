module 0x60fabab814b7031bbfbb8daeb1265220110874db49f56d5dc8efa73c70cf87e3::timelines {
    struct TIMELINES has drop {
        dummy_field: bool,
    }

    fun init(arg0: TIMELINES, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"44eeca0a87e1867817ef6b850a59ae67bcde6493282e730985942f6e9cd6e414")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"44eeca0a87e1867817ef6b850a59ae67bcde6493282e730985942f6e9cd6e414"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TIMELINES>(arg0, 9, 0x1::string::utf8(b"TIMELINES"), 0x1::string::utf8(b"evucexvec"), 0x1::string::utf8(b"exchange stock stock exchange"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/d6dff6b4-892f-4d6c-9300-299ca343c6f9/df642ab734a70ae971200fbfa5f0811510de417ea3ee2eac1dc6f5365651daac.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TIMELINES>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TIMELINES>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

