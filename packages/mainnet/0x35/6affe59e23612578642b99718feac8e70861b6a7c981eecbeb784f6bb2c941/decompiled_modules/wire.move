module 0x356affe59e23612578642b99718feac8e70861b6a7c981eecbeb784f6bb2c941::wire {
    struct WIRE has drop {
        dummy_field: bool,
    }

    fun init(arg0: WIRE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"0a17efb6aba0b3735c1fe8da816d231722b87dd88deec017a986013060cff8e5")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"0a17efb6aba0b3735c1fe8da816d231722b87dd88deec017a986013060cff8e5"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<WIRE>(arg0, 9, 0x1::string::utf8(b"WIRE"), 0x1::string::utf8(b"Live Wire"), 0x1::string::utf8(b"Every trade lights up live. Plug in."), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/cc1f4b82-e7ee-4f62-ad98-e306bab48305/178db6892da42aecb9568caf8258fab5e45e6e86fcf5a951d3bf6b194ff17176.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<WIRE>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<WIRE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

