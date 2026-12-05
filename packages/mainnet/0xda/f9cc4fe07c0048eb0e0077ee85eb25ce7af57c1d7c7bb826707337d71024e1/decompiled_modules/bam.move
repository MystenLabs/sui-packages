module 0xdaf9cc4fe07c0048eb0e0077ee85eb25ce7af57c1d7c7bb826707337d71024e1::bam {
    struct BAM has drop {
        dummy_field: bool,
    }

    fun init(arg0: BAM, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"023e1de93200d66a3217c1abdc2c8a68284ea2197a90f3dd91038d423df40ae7")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"023e1de93200d66a3217c1abdc2c8a68284ea2197a90f3dd91038d423df40ae7"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<BAM>(arg0, 9, 0x1::string::utf8(b"BAM"), 0x1::string::utf8(b"BAM"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/a9ea26686c1ca14a38b208d2108617efe8ee10e79c15d2c3f67b7a5456d9cefb.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<BAM>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<BAM>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

