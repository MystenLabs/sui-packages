module 0xe6ec08c91eee288f20e412b5585734614b6fe8809e0c54b97156ef8ee5199b1e::vell {
    struct VELL has drop {
        dummy_field: bool,
    }

    fun init(arg0: VELL, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (false) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0a4d07fba862afa9baf3ad409798831be738203d65c0fc2981f9c99dbb189660")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0a4d07fba862afa9baf3ad409798831be738203d65c0fc2981f9c99dbb189660"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<VELL>(arg0, 9, 0x1::string::utf8(b"VELL"), 0x1::string::utf8(b"Vellum"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/e0c57424-435b-48f4-92a4-47df6e1ad8af/c854b56a9c4e314c7a51a230bc3e88395ece6e74e155e6c069863459c3c1524f.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<VELL>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<VELL>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

