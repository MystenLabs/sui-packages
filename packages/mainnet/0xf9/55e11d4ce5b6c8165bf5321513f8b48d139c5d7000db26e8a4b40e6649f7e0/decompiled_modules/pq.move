module 0xf955e11d4ce5b6c8165bf5321513f8b48d139c5d7000db26e8a4b40e6649f7e0::pq {
    struct PQ has drop {
        dummy_field: bool,
    }

    fun init(arg0: PQ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0a17efb6aba0b3735c1fe8da816d231722b87dd88deec017a986013060cff8e5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0a17efb6aba0b3735c1fe8da816d231722b87dd88deec017a986013060cff8e5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<PQ>(arg0, 9, 0x1::string::utf8(b"PQ"), 0x1::string::utf8(b"PQ"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/986d1050-bef8-4ab5-9d22-db0cf1018a50/2d008228744f061e1c0af927ab1a4fa2cd1fd0a3245e57624eaf523b1ea3d193.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<PQ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<PQ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

