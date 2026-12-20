module 0xbbb6cb23b9c0b96da9b3df78c008019f304df92f22292f18ba3a1ef8f85b48b7::tard {
    struct TARD has drop {
        dummy_field: bool,
    }

    fun init(arg0: TARD, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"9e06771f725faafa7c53e7e6edb2b794e44a67050716916822dae8e5ebdebf95")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"9e06771f725faafa7c53e7e6edb2b794e44a67050716916822dae8e5ebdebf95"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<TARD>(arg0, 9, 0x1::string::utf8(b"TARD"), 0x1::string::utf8(b"CUSTARD"), 0x1::string::utf8(x"41206c6f7661626c652c20696e74656c6c65637475616c6c79206368616c6c656e676564206f776c2077697468206578747261206368726f6d6f736f6d65732c206a75737420747279696e6720746f2066696e642068697320776179207468726f7567682074686520776f726c642c206120707572706f736520e2809420616e64206120746f6b656e20746f2070616972207769746820616e64206861766520706c6179646174657320776974682e"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/160791bb-e612-41ef-aa24-ba6ef0a487e2/03026108a7228685eeb7a3242284b79299f1334539bf1a4d03ae603a7c5fe4fc.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<TARD>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<TARD>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

