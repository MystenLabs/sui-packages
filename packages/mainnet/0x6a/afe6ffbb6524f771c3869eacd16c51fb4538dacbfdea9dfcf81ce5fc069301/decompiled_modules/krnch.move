module 0x6aafe6ffbb6524f771c3869eacd16c51fb4538dacbfdea9dfcf81ce5fc069301::krnch {
    struct KRNCH has drop {
        dummy_field: bool,
    }

    fun init(arg0: KRNCH, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"d6778f508ed44f20101263dee2bafbeca4f3046f2dc4786050b83f82a8dabd60")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"d6778f508ed44f20101263dee2bafbeca4f3046f2dc4786050b83f82a8dabd60"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<KRNCH>(arg0, 9, 0x1::string::utf8(b"KRNCH"), 0x1::string::utf8(b"KRANCHI"), 0x1::string::utf8(b"#KRANCHI | Beyond the charts, beyond the noise. A different perspective, a new journey in the crypto universe. Stay curious. Stay ahead."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/ada2cce627e2e8857f1a554445ab2219ee04c59cee0a6fd39cd710d863a26525.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<KRNCH>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<KRNCH>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

