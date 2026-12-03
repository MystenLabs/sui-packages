module 0xff981d52068b62649437646cd4a8619dc2e674475128be4504391c10fa2e1c31::xz {
    struct XZ has drop {
        dummy_field: bool,
    }

    fun init(arg0: XZ, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"77646711bd1bfaaf10f1f47f8a9b043dc2c6ca4a1cc0617f0cf6f3e6f5e3df08")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"77646711bd1bfaaf10f1f47f8a9b043dc2c6ca4a1cc0617f0cf6f3e6f5e3df08"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<XZ>(arg0, 9, 0x1::string::utf8(b"XZ"), 0x1::string::utf8(b"oooo"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/375cb4082ea6df5760ad4624a290561b89223f0a6d6684a9e4fb7324c96ec419.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<XZ>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<XZ>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

