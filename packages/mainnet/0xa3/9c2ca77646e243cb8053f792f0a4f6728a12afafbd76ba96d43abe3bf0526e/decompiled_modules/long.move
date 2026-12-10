module 0xa39c2ca77646e243cb8053f792f0a4f6728a12afafbd76ba96d43abe3bf0526e::long {
    struct LONG has drop {
        dummy_field: bool,
    }

    fun init(arg0: LONG, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"29f9f018b219a85fdc2794bffef495c85ce999684c4546912617d731b2e47025")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"29f9f018b219a85fdc2794bffef495c85ce999684c4546912617d731b2e47025"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<LONG>(arg0, 9, 0x1::string::utf8(b"LONG"), 0x1::string::utf8(b"Long"), 0x1::string::utf8(b"$LONG is the green dragon of Sui. Red hoodie, red shades, helmet stays on. Built for the long candle. Live on Blast."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/3cb95c61-2692-4d2a-b52a-b742fab0d8fc/a58a976e822dff92877cd5b02c53429951dcfc332e13637c07654f308fdddc07.webp"), v0, true, 100, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<LONG>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<LONG>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

