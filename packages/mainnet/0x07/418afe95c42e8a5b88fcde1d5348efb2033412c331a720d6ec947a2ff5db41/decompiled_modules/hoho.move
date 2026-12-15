module 0x7418afe95c42e8a5b88fcde1d5348efb2033412c331a720d6ec947a2ff5db41::hoho {
    struct HOHO has drop {
        dummy_field: bool,
    }

    fun init(arg0: HOHO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"c5eb2b528a5aa64bae38bb57439c30799fd5f2a5010b8987f6de0c41ba90374a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"c5eb2b528a5aa64bae38bb57439c30799fd5f2a5010b8987f6de0c41ba90374a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HOHO>(arg0, 6, 0x1::string::utf8(b"HOHO"), 0x1::string::utf8(b"HODL"), 0x1::string::utf8(b"HOOOODDDLLL"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/13d20f9f-5f1c-483e-9dbe-03066a75cee4/771fc512dc6a5ca9dc2e374f015373af675d8064551a7038e4281176e7d07402.webp"), v0, true, 100, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HOHO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HOHO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

