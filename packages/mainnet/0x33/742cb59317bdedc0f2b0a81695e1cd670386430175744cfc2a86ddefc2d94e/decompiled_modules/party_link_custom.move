module 0x33742cb59317bdedc0f2b0a81695e1cd670386430175744cfc2a86ddefc2d94e::party_link_custom {
    struct Custom has drop {
        dummy_field: bool,
    }

    struct CustomLink has drop {
        label: 0x1::string::String,
        url: 0x1::string::String,
    }

    public fun add(arg0: &mut 0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::PartyLinks, arg1: vector<0x1::string::String>, arg2: vector<0x1::string::String>) {
        let v0 = 0x1::vector::length<0x1::string::String>(&arg1);
        assert!(v0 > 0 && v0 <= 20, 0);
        assert!(0x1::vector::length<0x1::string::String>(&arg2) == v0, 1);
        0x1::vector::reverse<0x1::string::String>(&mut arg2);
        let v1 = 0x1::vector::empty<CustomLink>();
        0x1::vector::reverse<0x1::string::String>(&mut arg1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(&arg1)) {
            let v3 = &mut v1;
            let v4 = 0x1::vector::pop_back<0x1::string::String>(&mut arg1);
            let v5 = 0x1::vector::pop_back<0x1::string::String>(&mut arg2);
            let v6 = 0x1::string::length(&v4);
            assert!(v6 > 0 && v6 <= 40, 2);
            assert!(!0x1::string::is_empty(&v5), 3);
            let v7 = CustomLink{
                label : v4,
                url   : v5,
            };
            0x1::vector::push_back<CustomLink>(v3, v7);
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(arg1);
        let v8 = Custom{dummy_field: false};
        0xe147c283ce2993944aae24da2fa2918153f50505f75903ba8e15caff74074681::party_link::add<Custom>(arg0, v8, 0x1::bcs::to_bytes<vector<CustomLink>>(&v1));
    }

    // decompiled from Move bytecode v7
}

