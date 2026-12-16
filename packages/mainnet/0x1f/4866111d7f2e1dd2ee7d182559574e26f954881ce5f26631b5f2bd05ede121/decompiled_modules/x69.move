module 0x1f4866111d7f2e1dd2ee7d182559574e26f954881ce5f26631b5f2bd05ede121::x69 {
    struct X69 has drop {
        dummy_field: bool,
    }

    fun init(arg0: X69, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"dc62690b9ffc0d8aebfdf778bb84f0f5d7323c26ec576eaf3404d98f3b6bb7f9")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"dc62690b9ffc0d8aebfdf778bb84f0f5d7323c26ec576eaf3404d98f3b6bb7f9"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<X69>(arg0, 9, 0x1::string::utf8(b"X69"), 0x1::string::utf8(b"69X"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/4a022584-5872-4536-abf1-52cba6402049/6f982a5c875938175cb7cfa2ca0e932b130adb211bab81960fb11843be4a1c21.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<X69>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<X69>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

