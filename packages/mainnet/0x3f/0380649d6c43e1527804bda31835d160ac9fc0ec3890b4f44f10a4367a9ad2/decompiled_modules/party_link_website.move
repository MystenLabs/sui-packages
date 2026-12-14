module 0x3f0380649d6c43e1527804bda31835d160ac9fc0ec3890b4f44f10a4367a9ad2::party_link_website {
    struct Website has drop {
        dummy_field: bool,
    }

    public fun add(arg0: &mut 0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::PartyLinks, arg1: 0x1::string::String) {
        let v0 = Website{dummy_field: false};
        0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::add<Website>(arg0, v0, 0x1::string::into_bytes(arg1));
    }

    // decompiled from Move bytecode v7
}

