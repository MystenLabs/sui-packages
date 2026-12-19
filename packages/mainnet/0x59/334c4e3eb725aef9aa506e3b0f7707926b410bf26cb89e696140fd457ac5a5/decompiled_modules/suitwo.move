module 0x59334c4e3eb725aef9aa506e3b0f7707926b410bf26cb89e696140fd457ac5a5::suitwo {
    struct SUITWO has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUITWO, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"03c5c96141923649f73ba77f70c895a2090856b862c65efceb96c25ad613d67a")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"03c5c96141923649f73ba77f70c895a2090856b862c65efceb96c25ad613d67a"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<SUITWO>(arg0, 9, 0x1::string::utf8(b"SUITWO"), 0x1::string::utf8(b"Suitwo"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2ee40b63-68b3-4303-b63a-d2fa71a676c8/20987569df5f7b41c7a965209dd455840a0a574afb5e33c19150c252dba75234.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<SUITWO>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<SUITWO>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

