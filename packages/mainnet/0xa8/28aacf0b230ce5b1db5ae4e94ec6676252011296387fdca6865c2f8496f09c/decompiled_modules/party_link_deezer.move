module 0xa828aacf0b230ce5b1db5ae4e94ec6676252011296387fdca6865c2f8496f09c::party_link_deezer {
    struct Deezer has drop {
        dummy_field: bool,
    }

    public fun add(arg0: &mut 0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::PartyLinks, arg1: 0x1::string::String) {
        let v0 = 0x1::string::into_bytes(arg1);
        let v1 = 0x1::vector::length<u8>(&v0);
        assert!(v1 >= 1 && v1 <= 20, 0);
        let v2 = &v0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u8>(v2)) {
            assert!(is_allowed(*0x1::vector::borrow<u8>(v2, v3)), 1);
            v3 = v3 + 1;
        };
        let v4 = Deezer{dummy_field: false};
        0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::add<Deezer>(arg0, v4, v0);
    }

    fun is_allowed(arg0: u8) : bool {
        arg0 >= 48 && arg0 <= 57
    }

    // decompiled from Move bytecode v7
}

