module 0x91d6a9d0f83cc8e34af3b3fdddc15f5415e60e91d830060963fc241082343637::testport {
    struct TESTPORT has drop {
        dummy_field: bool,
    }

    fun init(arg0: TESTPORT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"cf89b225369cf457d00d60f4359f5273bbf476a03997291a35b2c0dab9b3b4fe")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"cf89b225369cf457d00d60f4359f5273bbf476a03997291a35b2c0dab9b3b4fe"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TESTPORT>(arg0, 9, 0x1::string::utf8(b"TESTPORT"), 0x1::string::utf8(b"Testport"), 0x1::string::utf8(b"Test coin for checking the launch flow on dev. Not for trading."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/ddcab439-18d2-4ca4-b75e-bf75e3de3f75/35fbc1ebb5a411fc539e2f9a38defbf5ad83af05d001466a387639fd1afad700.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TESTPORT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TESTPORT>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

