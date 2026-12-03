module 0x924c116060707cd3da42e538ae4e31bcafe6591b3aaa500af5fbf2bde11231c0::liq {
    struct LIQ has drop {
        dummy_field: bool,
    }

    fun init(arg0: LIQ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"73f5f938b5f5535b752b3afb59cd402f06ea4b81e12de54ceb31665c1bbcaa4e"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<LIQ>(arg0, 9, 0x1::string::utf8(b"LIQ"), 0x1::string::utf8(b"LIQUOR"), 0x1::string::utf8(b"LIQUOR: Mixing AI-powered innovation with unstoppable meme energy on the Sui blockchain"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/e44e9083f94a632e40dee6c4351bb8392fe5d553db80ae123b83cbdbdd1c1b6b.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<LIQ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<LIQ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

