module 0x26a047fc306856ca1fa770638012707064a28011310f12af8533c7643a3da63a::nadbot {
    struct NADBOT has drop {
        dummy_field: bool,
    }

    fun init(arg0: NADBOT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"dfe2fd8280c1e50b8a846b8da6a3c0c4d40ff858ded3fb6b436d41b23ae1ab60")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"dfe2fd8280c1e50b8a846b8da6a3c0c4d40ff858ded3fb6b436d41b23ae1ab60"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<NADBOT>(arg0, 9, 0x1::string::utf8(b"NADBOT"), 0x1::string::utf8(b"Nadbot"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/e51643fd-0ab9-467e-ad6e-f4efd3e15e7e/5ff9cedc18a8b5f6e1a92b0039307925b9d1ce8b0e0e1ff3c370763ccf64c723.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<NADBOT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<NADBOT>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

