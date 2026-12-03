module 0xa11ea961e0f08c74f44ce353dc3e07ee17c5896e689cd2ecabf23e81cf70320b::suishi {
    struct SUISHI has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUISHI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SUISHI>(arg0, 9, 0x1::string::utf8(b"SUISHI"), 0x1::string::utf8(b"SUISHICAT"), 0x1::string::utf8(b"Suishicat: The purr-fect blend of AI, memes, and Sui innovation!"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2a47c576aedd51b3145e9e4808851050ea1a2da24403e4cf874f35914c37a76e.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SUISHI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SUISHI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

