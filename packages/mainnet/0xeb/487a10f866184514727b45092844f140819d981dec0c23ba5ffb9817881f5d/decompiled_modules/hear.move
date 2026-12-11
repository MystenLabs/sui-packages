module 0xeb487a10f866184514727b45092844f140819d981dec0c23ba5ffb9817881f5d::hear {
    struct HEAR has drop {
        dummy_field: bool,
    }

    fun init(arg0: HEAR, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"f943de4df17205a85bf95e6099d67fb80b5efd5f50e56aa9be6e2987f06048a7")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"f943de4df17205a85bf95e6099d67fb80b5efd5f50e56aa9be6e2987f06048a7"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<HEAR>(arg0, 9, 0x1::string::utf8(b"HEAR"), 0x1::string::utf8(b"H EARING THINGS"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/020f2be7-760e-4e36-af2e-352dce886b62/90c17255bf9adfc6008d0b5dc9c686986a531041a6e7b3fd32581c3c62f8c87b.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<HEAR>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<HEAR>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

