module 0xb2616cbae63e965c4511e82cc7508f8910dba86a308db34d05e3c9d71f5ebc16::mq {
    struct MQ has drop {
        dummy_field: bool,
    }

    fun init(arg0: MQ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"43e72d3a92c78ace11c701ac6ad9057595235cd264a91e1b5d94b7c1403764b4")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"43e72d3a92c78ace11c701ac6ad9057595235cd264a91e1b5d94b7c1403764b4"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<MQ>(arg0, 9, 0x1::string::utf8(b"MQ"), 0x1::string::utf8(b"MQ"), 0x1::string::utf8(x"f09f90b120546865207175616e74756d2065726120697320636f6d696e672e20537461792061686561642c207374617920756e627265616b61626c652e20e29a9befb88f"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1c22e645-2a0c-4e03-8e61-a12b67d31b74/02b8e33df2f05d069f3012050649fb5429f518b1ad6729886b1d4d2c01df54ae.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<MQ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MQ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

