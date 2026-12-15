module 0xc2fd838bb18edeb2e4c099bdfa0c68121df6fd262071d9e959d722c2826283b5::merilon {
    struct MERILON has drop {
        dummy_field: bool,
    }

    fun init(arg0: MERILON, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"bd88afc1fdb84aa49d08a1ea066042e063c154c544cb95eb26f4d9e63190718c")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"bd88afc1fdb84aa49d08a1ea066042e063c154c544cb95eb26f4d9e63190718c"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<MERILON>(arg0, 9, 0x1::string::utf8(b"MERILON"), 0x1::string::utf8(b"Merilon"), 0x1::string::utf8(x"53696e6761706f72652043756c74206d6572696c6f6e200a0a546865206c696f6e207468652077617465722074686520737569"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/f16e133c-3ded-4300-8412-23dfd855970f/0427e7833ac0a7cb75e7144c428fb1454f24213299124c516f74a63a548a199b.webp"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<MERILON>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MERILON>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

