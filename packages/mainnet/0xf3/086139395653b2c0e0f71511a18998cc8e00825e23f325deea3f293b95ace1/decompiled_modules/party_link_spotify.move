module 0xf3086139395653b2c0e0f71511a18998cc8e00825e23f325deea3f293b95ace1::party_link_spotify {
    struct Spotify has drop {
        dummy_field: bool,
    }

    public fun add(arg0: &mut 0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::PartyLinks, arg1: 0x1::string::String) {
        let v0 = 0x1::string::into_bytes(arg1);
        assert!(0x1::vector::length<u8>(&v0) == 22, 0);
        let v1 = &v0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v1)) {
            assert!(is_allowed(*0x1::vector::borrow<u8>(v1, v2)), 1);
            v2 = v2 + 1;
        };
        let v3 = Spotify{dummy_field: false};
        0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::add<Spotify>(arg0, v3, v0);
    }

    fun is_allowed(arg0: u8) : bool {
        if (arg0 >= 48 && arg0 <= 57) {
            true
        } else if (arg0 >= 97 && arg0 <= 122) {
            true
        } else {
            arg0 >= 65 && arg0 <= 90
        }
    }

    // decompiled from Move bytecode v7
}

