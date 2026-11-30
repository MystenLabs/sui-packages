module 0x195712cda7a36b051cbfc7bcaadcbee5bbecf439754ed636ca340a9f3788e6d9::release_description {
    struct ReleaseDescriptionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReleaseDescriptionSetEvent has copy, drop {
        release_id: 0x2::object::ID,
        description: 0x1::string::String,
    }

    struct ReleaseDescriptionClearedEvent has copy, drop {
        release_id: 0x2::object::ID,
    }

    public fun clear_description(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::ReleaseAdminCap) {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid_mut(arg0, arg1);
        let v1 = ReleaseDescriptionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ReleaseDescriptionKey>(v0, v1)) {
            let v2 = ReleaseDescriptionKey{dummy_field: false};
            0x2::dynamic_field::remove<ReleaseDescriptionKey, 0x1::string::String>(v0, v2);
            let v3 = ReleaseDescriptionClearedEvent{release_id: 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release>(arg0)};
            0x2::event::emit<ReleaseDescriptionClearedEvent>(v3);
        };
    }

    public fun description(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release) : &0x1::string::String {
        assert!(has_description(arg0), 0);
        let v0 = ReleaseDescriptionKey{dummy_field: false};
        0x2::dynamic_field::borrow<ReleaseDescriptionKey, 0x1::string::String>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid(arg0), v0)
    }

    public fun has_description(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release) : bool {
        let v0 = ReleaseDescriptionKey{dummy_field: false};
        0x2::dynamic_field::exists<ReleaseDescriptionKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid(arg0), v0)
    }

    public fun set_description(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::ReleaseAdminCap, arg2: 0x1::string::String) {
        assert!(!0x1::string::is_empty(&arg2), 1);
        assert!(0x1::string::length(&arg2) <= 8192, 2);
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid_mut(arg0, arg1);
        let v1 = ReleaseDescriptionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ReleaseDescriptionKey>(v0, v1)) {
            let v2 = ReleaseDescriptionKey{dummy_field: false};
            let v3 = 0x2::dynamic_field::borrow_mut<ReleaseDescriptionKey, 0x1::string::String>(v0, v2);
            if (*v3 == arg2) {
                return
            };
            *v3 = arg2;
        } else {
            let v4 = ReleaseDescriptionKey{dummy_field: false};
            0x2::dynamic_field::add<ReleaseDescriptionKey, 0x1::string::String>(v0, v4, arg2);
        };
        let v5 = ReleaseDescriptionSetEvent{
            release_id  : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release>(arg0),
            description : arg2,
        };
        0x2::event::emit<ReleaseDescriptionSetEvent>(v5);
    }

    // decompiled from Move bytecode v7
}

