module 0x161c92bab31a58c7d06e6e5ad55f3d407587e8c5470fabf66284f8ff81ccb25b::pqs {
    struct PQS has drop {
        dummy_field: bool,
    }

    fun init(arg0: PQS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = if (true) {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_account(x"ff05d3be3cf37c17ad80cbf4da5bcc2b8b78258b9d57ce44e405f0ee07f167e2")
        } else {
            0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::creator_authority::new_address(0x2::address::from_bytes(x"ff05d3be3cf37c17ad80cbf4da5bcc2b8b78258b9d57ce44e405f0ee07f167e2"))
        };
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::new<PQS>(arg0, 9, 0x1::string::utf8(b"PQS"), 0x1::string::utf8(b"PQS"), 0x1::string::utf8(b""), 0x1::string::utf8(b"https://h4swpwiztxadr5wd.public.blob.vercel-storage.com/create-logos/fe699dd8-2f11-4eaf-8ed3-d9ab44d0fcb6/c1be1316700307901918bbb85a81adcd16bfbdf5a98e35f8de2e7910a004e5aa.webp"), v0, true, 0, arg1);
        0x2::transfer::public_transfer<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch_ticket::LaunchTicket<PQS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<PQS>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

