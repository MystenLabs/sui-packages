module 0x34f388ae6a399a318738daeaa981490bb4baeb76e36890f120bb966c177743d0::release_genre {
    struct ReleaseGenreKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct ReleaseGenreAddedEvent has copy, drop {
        release_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
        genre_name: 0x1::string::String,
    }

    struct ReleaseGenreRemovedEvent has copy, drop {
        release_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
    }

    public fun add_genre(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::ReleaseAdminCap, arg2: &0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre) {
        let v0 = 0x2::object::id<0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre>(arg2);
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid_mut(arg0, arg1);
        let v2 = ReleaseGenreKey{pos0: v0};
        assert!(!0x2::dynamic_field::exists<ReleaseGenreKey>(v1, v2), 0);
        let v3 = ReleaseGenreKey{pos0: v0};
        0x2::dynamic_field::add<ReleaseGenreKey, bool>(v1, v3, true);
        let v4 = ReleaseGenreAddedEvent{
            release_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg0),
            genre_id   : v0,
            genre_name : *0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::name(arg2),
        };
        0x2::event::emit<ReleaseGenreAddedEvent>(v4);
    }

    public fun has_genre(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: 0x2::object::ID) : bool {
        let v0 = ReleaseGenreKey{pos0: arg1};
        0x2::dynamic_field::exists<ReleaseGenreKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid(arg0), v0)
    }

    public fun remove_genre(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::ReleaseAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid_mut(arg0, arg1);
        let v1 = ReleaseGenreKey{pos0: arg2};
        assert!(0x2::dynamic_field::exists<ReleaseGenreKey>(v0, v1), 1);
        let v2 = ReleaseGenreKey{pos0: arg2};
        0x2::dynamic_field::remove<ReleaseGenreKey, bool>(v0, v2);
        let v3 = ReleaseGenreRemovedEvent{
            release_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg0),
            genre_id   : arg2,
        };
        0x2::event::emit<ReleaseGenreRemovedEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

