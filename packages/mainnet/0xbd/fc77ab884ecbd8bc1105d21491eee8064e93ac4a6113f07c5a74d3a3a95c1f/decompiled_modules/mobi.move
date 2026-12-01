module 0xbdfc77ab884ecbd8bc1105d21491eee8064e93ac4a6113f07c5a74d3a3a95c1f::mobi {
    struct MOBI has drop {
        dummy_field: bool,
    }

    fun init(arg0: MOBI, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1f44a8e9fab4380228fe9c1bcc27d99b7f6ea76a8e18b5c178ca18cd46fb33c4::sale_token::new<MOBI>(arg0, 9, 0x1::string::utf8(b"MOBI"), 0x1::string::utf8(b"mobi"), 0x1::string::utf8(b"mobi"), 0x1::string::utf8(b""), arg1);
        0x2::transfer::public_transfer<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::sealed_treasury_cap::SealedTreasuryCap<MOBI>>(v1, 0x2::tx_context::sender(arg1));
        if (false) {
            0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<MOBI>>(0x2::coin_registry::finalize<MOBI>(v0, arg1), @0x3e7a);
        } else {
            0x2::coin_registry::finalize_and_delete_metadata_cap<MOBI>(v0, arg1);
        };
    }

    // decompiled from Move bytecode v7
}

