module 0xe6e0778c7d0c1e6179ebf1343d6f2752a795d7806e7461a45fa80ea32af45ab3::x69 {
    struct X69 has drop {
        dummy_field: bool,
    }

    fun init(arg0: X69, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"62301d501aee4a0857f7cc813340a9c69ee12825d010536440f6e0a66bd9aa62")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"62301d501aee4a0857f7cc813340a9c69ee12825d010536440f6e0a66bd9aa62"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<X69>(arg0, 9, 0x1::string::utf8(b"X69"), 0x1::string::utf8(b"69x"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/be20ee9c-327f-4c9a-90f1-1a6ce9d30da7/6f982a5c875938175cb7cfa2ca0e932bba244ad7600db4c8f7686c63315a7c3e.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<X69>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<X69>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

