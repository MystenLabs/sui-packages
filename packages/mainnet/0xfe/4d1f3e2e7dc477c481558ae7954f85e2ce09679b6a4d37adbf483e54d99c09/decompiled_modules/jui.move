module 0xfe4d1f3e2e7dc477c481558ae7954f85e2ce09679b6a4d37adbf483e54d99c09::jui {
    struct JUI has drop {
        dummy_field: bool,
    }

    fun init(arg0: JUI, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"a86f6525ac15d4450662ae9774445b0532811f7638753d9af912ac9583b861b2")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"a86f6525ac15d4450662ae9774445b0532811f7638753d9af912ac9583b861b2"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<JUI>(arg0, 9, 0x1::string::utf8(b"JUI"), 0x1::string::utf8(b"Jui on Sui"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/56c0b73e-d774-4a2c-8bab-baadcaa66b1b/ebe44cf279393b30c68976e775bd6cf7cd527ec9252ec4c232238fd976c8702e.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<JUI>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<JUI>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

