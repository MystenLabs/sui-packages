module 0xe280c7d8b555228cd3610a861c004e7b34aeb8cb88a86812c8de7261c5481813::ryu {
    struct RYU has drop {
        dummy_field: bool,
    }

    fun init(arg0: RYU, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"6a7e9744f64d40dd77bfd26934aaeac5bed8f5059a404e887d107afdc73389d5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"6a7e9744f64d40dd77bfd26934aaeac5bed8f5059a404e887d107afdc73389d5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<RYU>(arg0, 9, 0x1::string::utf8(b"RYU"), 0x1::string::utf8(b"Sui Ryu"), 0x1::string::utf8(b"Ryu is a japanese cult"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/SUUiFEQAoIJzN8x_B8T-5bFFn8U23908qvdsLbMjhk8BAQAeAA"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<RYU>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<RYU>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

