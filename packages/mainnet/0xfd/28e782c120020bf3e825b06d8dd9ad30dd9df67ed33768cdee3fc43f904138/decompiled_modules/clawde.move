module 0xfd28e782c120020bf3e825b06d8dd9ad30dd9df67ed33768cdee3fc43f904138::clawde {
    struct CLAWDE has drop {
        dummy_field: bool,
    }

    fun init(arg0: CLAWDE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"d8e50131e99dbc80b433ceba82ba03ec9596e9fa9ffbf83c2d919fe6fd452f92")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"d8e50131e99dbc80b433ceba82ba03ec9596e9fa9ffbf83c2d919fe6fd452f92"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<CLAWDE>(arg0, 9, 0x1::string::utf8(b"CLAWDE"), 0x1::string::utf8(b"Clawde"), 0x1::string::utf8(b"Website and Community coming"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/79T0h-bK065p7Vs6-yYJc8bhI7n-IzLgyQSymm5P-iIBAQATAA"), v0, false, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<CLAWDE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<CLAWDE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

