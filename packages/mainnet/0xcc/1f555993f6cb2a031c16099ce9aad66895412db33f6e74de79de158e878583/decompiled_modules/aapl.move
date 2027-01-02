module 0xcc1f555993f6cb2a031c16099ce9aad66895412db33f6e74de79de158e878583::aapl {
    struct AAPL has drop {
        dummy_field: bool,
    }

    fun init(arg0: AAPL, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"cad599f22dc5f388a537478a533d6daf751e10753fb49f22d5a6b06302e7b0a8")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"cad599f22dc5f388a537478a533d6daf751e10753fb49f22d5a6b06302e7b0a8"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<AAPL>(arg0, 9, 0x1::string::utf8(b"AAPL"), 0x1::string::utf8(b"AAPL"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2b0685fb-8a53-42f7-90d9-37d24e8983a3/5c5d8c9a9ea585c4be4f9095d55f5d54e8d1563018e204b5447763720561f5bb.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<AAPL>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<AAPL>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

