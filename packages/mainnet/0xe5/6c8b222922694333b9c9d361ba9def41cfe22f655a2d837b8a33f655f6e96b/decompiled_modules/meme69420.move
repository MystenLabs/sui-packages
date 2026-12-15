module 0xe56c8b222922694333b9c9d361ba9def41cfe22f655a2d837b8a33f655f6e96b::meme69420 {
    struct MEME69420 has drop {
        dummy_field: bool,
    }

    fun init(arg0: MEME69420, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"2fddb27fecff914dd7a8750c06b05f7ab286c2686da7eee81c2a4f18fab4e438")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"2fddb27fecff914dd7a8750c06b05f7ab286c2686da7eee81c2a4f18fab4e438"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<MEME69420>(arg0, 9, 0x1::string::utf8(b"MEME69420"), 0x1::string::utf8(b"BLUBMANIFESTONELOFI"), 0x1::string::utf8(b"BLAST MEME PAIR INDEX"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/bf21ec5f-b306-45a4-a115-1735b37ded03/c24be1d5aba1d6c7deb2291863d5c0da4a932e2609510c95d3851504813dd6d3.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<MEME69420>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MEME69420>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

