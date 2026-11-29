module 0xb2a537a1cfdb619ad84c39daa979744110cdd21e5b90bf871f2f3df1a7f3554b::nfa {
    struct NFA has drop {
        dummy_field: bool,
    }

    fun init(arg0: NFA, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"68809f1547aef0432c8518f9e8f67fffff9e0ccd6a5000b05ef150bc8aa7cc0b")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"68809f1547aef0432c8518f9e8f67fffff9e0ccd6a5000b05ef150bc8aa7cc0b"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<NFA>(arg0, 9, 0x1::string::utf8(b"NFA"), 0x1::string::utf8(b"NFA"), 0x1::string::utf8(b"NOT FINANCIAL ADVISE"), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/9cfb579e43abbf08beace1eda00c49f5a778d3decc37b98644d9e459d73cf008.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<NFA>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<NFA>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

