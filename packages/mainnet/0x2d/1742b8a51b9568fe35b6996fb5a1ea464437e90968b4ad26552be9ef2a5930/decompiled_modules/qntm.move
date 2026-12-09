module 0x2d1742b8a51b9568fe35b6996fb5a1ea464437e90968b4ad26552be9ef2a5930::qntm {
    struct QNTM has drop {
        dummy_field: bool,
    }

    fun init(arg0: QNTM, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"9ef17b0401eb39e5eb7dd3eba03450ee560983e3969b3e01bd167fc6c095d0fa")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"9ef17b0401eb39e5eb7dd3eba03450ee560983e3969b3e01bd167fc6c095d0fa"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<QNTM>(arg0, 9, 0x1::string::utf8(b"QNTM"), 0x1::string::utf8(b"Quantomb"), 0x1::string::utf8(b"we r all ded. its all over"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/4831644e-7164-4115-aff6-b0daaf069e9c/0cdc283acf8099f3d63c26b29aa74fef93ea33a2195ec89d3bd6c377eef99965.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<QNTM>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<QNTM>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

