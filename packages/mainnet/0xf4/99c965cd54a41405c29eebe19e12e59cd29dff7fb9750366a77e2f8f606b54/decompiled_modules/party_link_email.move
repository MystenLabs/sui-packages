module 0xf499c965cd54a41405c29eebe19e12e59cd29dff7fb9750366a77e2f8f606b54::party_link_email {
    struct Email has drop {
        dummy_field: bool,
    }

    public fun add(arg0: &mut 0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::PartyLinks, arg1: 0x1::string::String) {
        let v0 = Email{dummy_field: false};
        0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::add<Email>(arg0, v0, 0x1::string::into_bytes(arg1));
    }

    // decompiled from Move bytecode v7
}

