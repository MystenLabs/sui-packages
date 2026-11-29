module 0x821e205d4d04768f7821e5d03fb275d29a3664fe4b2a6eaaef2649d108de75f3::rbf {
    struct RBF has drop {
        dummy_field: bool,
    }

    fun init(arg0: RBF, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"5c9a38eceeab10d24bc063f6ccfc294730b14043aab4c7e0388d42d1f98ca732")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"5c9a38eceeab10d24bc063f6ccfc294730b14043aab4c7e0388d42d1f98ca732"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<RBF>(arg0, 9, 0x1::string::utf8(b"RBF"), 0x1::string::utf8(b"Retard From birth"), 0x1::string::utf8(b"Crypto nigg"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/1919ee744a78ae8259744ce8c2c18235a2a0c3fb41b9fa75d30e615932f78382.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<RBF>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<RBF>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

