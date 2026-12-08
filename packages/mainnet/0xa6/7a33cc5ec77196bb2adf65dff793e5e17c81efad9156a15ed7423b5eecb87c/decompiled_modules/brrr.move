module 0xa67a33cc5ec77196bb2adf65dff793e5e17c81efad9156a15ed7423b5eecb87c::brrr {
    struct BRRR has drop {
        dummy_field: bool,
    }

    fun init(arg0: BRRR, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"5dae35090b7c281bc95abd5be6215381d073e2f5be23477dd1d02b1fba8c00dc")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"5dae35090b7c281bc95abd5be6215381d073e2f5be23477dd1d02b1fba8c00dc"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<BRRR>(arg0, 6, 0x1::string::utf8(b"BRRR"), 0x1::string::utf8(b"The money printer"), 0x1::string::utf8(b"The money printer -cross chain liquidity with Solana and SUI"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/2959eded-c6ed-4d5e-a894-8d3e6028452c/fe856900575b7f31397efca38a8daebf14f5637ffd5c6abda5708b3de41add7b.webp"), v0, false, 200, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<BRRR>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<BRRR>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

