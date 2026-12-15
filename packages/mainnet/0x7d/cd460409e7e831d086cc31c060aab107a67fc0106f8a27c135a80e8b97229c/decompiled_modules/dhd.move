module 0x7dcd460409e7e831d086cc31c060aab107a67fc0106f8a27c135a80e8b97229c::dhd {
    struct DHD has drop {
        dummy_field: bool,
    }

    fun init(arg0: DHD, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"c11fd1aae6f7a2ea917412635093cbb90dff5913fc8f9e849d5eee4e81333042")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"c11fd1aae6f7a2ea917412635093cbb90dff5913fc8f9e849d5eee4e81333042"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<DHD>(arg0, 9, 0x1::string::utf8(b"DHD"), 0x1::string::utf8(b"Diamond hand Dog"), 0x1::string::utf8(b"Daimond hand dog"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/a40223b5-21ce-4808-886f-3f57dc041796/a6ac3bc9ff107567c56b2bde25a0b2ef7f64027a4f48a4b72bfec011be3c9be8.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<DHD>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<DHD>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

