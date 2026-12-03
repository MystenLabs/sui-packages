module 0xc182a95e6a4c6b8f78540a616ce3584f6a1b7e99e120240f54345bfd9833d63c::zx {
    struct ZX has drop {
        dummy_field: bool,
    }

    fun init(arg0: ZX, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"2b92d33b4ebdfa0b0f3a7264e1af9720a5ceccb1b61c9fb10873fa81c70a02bb")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"2b92d33b4ebdfa0b0f3a7264e1af9720a5ceccb1b61c9fb10873fa81c70a02bb"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<ZX>(arg0, 9, 0x1::string::utf8(b"ZX"), 0x1::string::utf8(b"xz"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/13c0bb57c2cb88398c8f21c412613767bb9b69cfbe4dc9bccb30359bb581760f.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<ZX>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<ZX>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

