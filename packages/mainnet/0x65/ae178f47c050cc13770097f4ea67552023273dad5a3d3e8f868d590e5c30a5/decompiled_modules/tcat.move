module 0x65ae178f47c050cc13770097f4ea67552023273dad5a3d3e8f868d590e5c30a5::tcat {
    struct TCAT has drop {
        dummy_field: bool,
    }

    fun init(arg0: TCAT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0cac1b5000ff82164143db5df4469e45e35151a154159fb4f1fee0b9cff31954")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0cac1b5000ff82164143db5df4469e45e35151a154159fb4f1fee0b9cff31954"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TCAT>(arg0, 9, 0x1::string::utf8(b"TCAT"), 0x1::string::utf8(b"Trencher Cat"), 0x1::string::utf8(x"46726f6d207472656e6368657320746f206d6f6f6e207769746820636174730a48656c6d657473206f6e"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/a76568e2-7635-46fb-a8bd-ec4c1597c257/cad8a4919bfc040aa1a568fe3b3e0cc9f9c12a1a71b3c472dc1c4b1ad8ee34d3.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TCAT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TCAT>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

