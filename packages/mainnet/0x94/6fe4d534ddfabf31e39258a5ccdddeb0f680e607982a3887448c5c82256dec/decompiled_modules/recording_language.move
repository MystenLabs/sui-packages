module 0x946fe4d534ddfabf31e39258a5ccdddeb0f680e607982a3887448c5c82256dec::recording_language {
    struct RecordingLanguageKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordingLanguagesSetEvent has copy, drop {
        recording_id: 0x2::object::ID,
        languages: vector<0x1::string::String>,
    }

    struct RecordingLanguagesClearedEvent has copy, drop {
        recording_id: 0x2::object::ID,
    }

    public fun clear_languages(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v1 = RecordingLanguageKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RecordingLanguageKey>(v0, v1)) {
            let v2 = RecordingLanguageKey{dummy_field: false};
            0x2::dynamic_field::remove<RecordingLanguageKey, vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>>(v0, v2);
            let v3 = RecordingLanguagesClearedEvent{recording_id: 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0)};
            0x2::event::emit<RecordingLanguagesClearedEvent>(v3);
        };
    }

    public fun has_languages(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) : bool {
        let v0 = RecordingLanguageKey{dummy_field: false};
        0x2::dynamic_field::exists<RecordingLanguageKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    public fun languages(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) : &vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode> {
        assert!(has_languages(arg0), 0);
        let v0 = RecordingLanguageKey{dummy_field: false};
        0x2::dynamic_field::borrow<RecordingLanguageKey, vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    public fun set_languages(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>) {
        assert!(0x1::vector::length<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(&arg2) <= 10, 1);
        let v0 = 0x2::vec_set::empty<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>();
        let v1 = &arg2;
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(v1)) {
            let v3 = 0x1::vector::borrow<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(v1, v2);
            assert!(!0x2::vec_set::contains<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(&v0, v3), 2);
            0x2::vec_set::insert<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(&mut v0, *v3);
            v2 = v2 + 1;
        };
        let v4 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v5 = RecordingLanguageKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RecordingLanguageKey>(v4, v5)) {
            let v6 = RecordingLanguageKey{dummy_field: false};
            let v7 = 0x2::dynamic_field::borrow_mut<RecordingLanguageKey, vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>>(v4, v6);
            if (*v7 == arg2) {
                return
            };
            *v7 = arg2;
        } else {
            let v8 = RecordingLanguageKey{dummy_field: false};
            0x2::dynamic_field::add<RecordingLanguageKey, vector<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>>(v4, v8, arg2);
        };
        let v9 = &arg2;
        let v10 = 0x1::vector::empty<0x1::string::String>();
        let v11 = 0;
        while (v11 < 0x1::vector::length<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(v9)) {
            0x1::vector::push_back<0x1::string::String>(&mut v10, 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::code(0x1::vector::borrow<0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode>(v9, v11)));
            v11 = v11 + 1;
        };
        let v12 = RecordingLanguagesSetEvent{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            languages    : v10,
        };
        0x2::event::emit<RecordingLanguagesSetEvent>(v12);
    }

    // decompiled from Move bytecode v7
}

