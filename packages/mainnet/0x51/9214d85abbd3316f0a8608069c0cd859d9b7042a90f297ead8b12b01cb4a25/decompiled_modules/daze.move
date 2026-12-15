module 0x519214d85abbd3316f0a8608069c0cd859d9b7042a90f297ead8b12b01cb4a25::daze {
    struct DAZE has drop {
        dummy_field: bool,
    }

    fun init(arg0: DAZE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"ce40263c426e4f8a7f7a0fd8b31051fc79fbc2daba326e274f7e42ab9fdde147")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"ce40263c426e4f8a7f7a0fd8b31051fc79fbc2daba326e274f7e42ab9fdde147"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<DAZE>(arg0, 9, 0x1::string::utf8(b"DAZE"), 0x1::string::utf8(b"Sun Daze"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/5dd957e4-b8ff-4bf7-be1c-758ceef91653/7888f7dbc708660da76df1866c98eaae164601d026dac6292fd50d505f5e317e.poster.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<DAZE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<DAZE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

