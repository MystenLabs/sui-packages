module 0x3adf2237ad2d15b14861f2c57faa073b46ac26ec593f8e261d15450964c97b51::hng {
    struct HNG has drop {
        dummy_field: bool,
    }

    fun init(arg0: HNG, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"43e72d3a92c78ace11c701ac6ad9057595235cd264a91e1b5d94b7c1403764b4")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"43e72d3a92c78ace11c701ac6ad9057595235cd264a91e1b5d94b7c1403764b4"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HNG>(arg0, 9, 0x1::string::utf8(b"HNG"), 0x1::string::utf8(b"Heronogas"), 0x1::string::utf8(b"superman on blast"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/058e7f4853c1c18a1f690e35c9384e1bbaf37ff8ecaff9dde09389c85c01cdae.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HNG>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HNG>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

