module 0xa36a16688dfd85d7c210ae8074002ca1e594cade5c66959d06e90fe4f2c29c5c::btc {
    struct BTC has drop {
        dummy_field: bool,
    }

    fun init(arg0: BTC, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"be6587ba0d633538f3341481f7502d03743fd7259baa0ee7ce4924334511fb13")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"be6587ba0d633538f3341481f7502d03743fd7259baa0ee7ce4924334511fb13"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<BTC>(arg0, 9, 0x1::string::utf8(b"BTC"), 0x1::string::utf8(b"Glitch"), 0x1::string::utf8(b"MOGSUI"), 0x1::string::utf8(b"https://viper-terminal.app/api/coin-icon/ca89503420d6b19d3c6c6d534216c40d43d23cd8c4dd366ad743696cd22bc3d1.png"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<BTC>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<BTC>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

