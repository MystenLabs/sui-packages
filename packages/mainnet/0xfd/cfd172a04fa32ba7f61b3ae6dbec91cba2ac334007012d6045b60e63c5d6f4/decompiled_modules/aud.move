module 0xfdcfd172a04fa32ba7f61b3ae6dbec91cba2ac334007012d6045b60e63c5d6f4::aud {
    struct AUD has drop {
        dummy_field: bool,
    }

    fun init(arg0: AUD, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"90865fd73815e441c80fddb1e0d436461f196a42197757be67ec7731cf3817f5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"90865fd73815e441c80fddb1e0d436461f196a42197757be67ec7731cf3817f5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<AUD>(arg0, 9, 0x1::string::utf8(b"AUD"), 0x1::string::utf8(b"Audacity"), 0x1::string::utf8(b"Sell your house, quit your job."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/41a91c16-59f6-48cf-a2ff-d17872216cb1/2dc71ecb9daf854e0698fcf9a4aea7adebe5a54396214f854f4cdbd43ecf83ac.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<AUD>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<AUD>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

