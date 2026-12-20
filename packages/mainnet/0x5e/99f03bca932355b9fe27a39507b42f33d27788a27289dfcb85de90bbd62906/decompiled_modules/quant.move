module 0x5e99f03bca932355b9fe27a39507b42f33d27788a27289dfcb85de90bbd62906::quant {
    struct QUANT has drop {
        dummy_field: bool,
    }

    fun init(arg0: QUANT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"39b1d86fd03ae49f2eb9b7e6cd1011ab77b5de91ac35539b95931e83f8d242ed")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"39b1d86fd03ae49f2eb9b7e6cd1011ab77b5de91ac35539b95931e83f8d242ed"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<QUANT>(arg0, 9, 0x1::string::utf8(b"QUANT"), 0x1::string::utf8(b"Quant"), 0x1::string::utf8(b"Relaunch Quant"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/df357c98-55fd-4bb3-82f9-7be26a35464b/af241c7453e1585906a18319a1193823b64c32b5150ab90316b69f0fd5a41c78.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<QUANT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<QUANT>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

