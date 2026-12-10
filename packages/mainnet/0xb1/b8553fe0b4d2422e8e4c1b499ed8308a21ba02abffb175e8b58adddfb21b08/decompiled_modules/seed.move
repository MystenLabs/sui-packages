module 0xb1b8553fe0b4d2422e8e4c1b499ed8308a21ba02abffb175e8b58adddfb21b08::seed {
    struct SEED has drop {
        dummy_field: bool,
    }

    fun init(arg0: SEED, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"4ade30af851559af7ec3f1203298e0eb7dc0a1b650e4bf3bae53a7670800b9ae")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"4ade30af851559af7ec3f1203298e0eb7dc0a1b650e4bf3bae53a7670800b9ae"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SEED>(arg0, 9, 0x1::string::utf8(b"SEED"), 0x1::string::utf8(b"Sui seed"), 0x1::string::utf8(b"Sui seed"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/9e813c54-a04c-405f-9ffe-8d2c9d23f257/2b69a1afa68ce8014c9ff6c04d3d281f6605c25285c68a9f6c08d592b62741dc.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SEED>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SEED>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

