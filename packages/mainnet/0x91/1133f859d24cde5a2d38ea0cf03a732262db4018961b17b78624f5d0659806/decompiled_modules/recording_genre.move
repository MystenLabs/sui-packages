module 0x911133f859d24cde5a2d38ea0cf03a732262db4018961b17b78624f5d0659806::recording_genre {
    struct RecordingGenreKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct RecordingGenreAddedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
        genre_name: 0x1::string::String,
    }

    struct RecordingGenreRemovedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
    }

    public fun add_genre(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: &0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre) {
        let v0 = 0x2::object::id<0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre>(arg2);
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v2 = RecordingGenreKey{pos0: v0};
        assert!(!0x2::dynamic_field::exists<RecordingGenreKey>(v1, v2), 0);
        let v3 = RecordingGenreKey{pos0: v0};
        0x2::dynamic_field::add<RecordingGenreKey, bool>(v1, v3, true);
        let v4 = RecordingGenreAddedEvent{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            genre_id     : v0,
            genre_name   : *0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::name(arg2),
        };
        0x2::event::emit<RecordingGenreAddedEvent>(v4);
    }

    public fun has_genre(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: 0x2::object::ID) : bool {
        let v0 = RecordingGenreKey{pos0: arg1};
        0x2::dynamic_field::exists<RecordingGenreKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    public fun remove_genre(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v1 = RecordingGenreKey{pos0: arg2};
        assert!(0x2::dynamic_field::exists<RecordingGenreKey>(v0, v1), 1);
        let v2 = RecordingGenreKey{pos0: arg2};
        0x2::dynamic_field::remove<RecordingGenreKey, bool>(v0, v2);
        let v3 = RecordingGenreRemovedEvent{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            genre_id     : arg2,
        };
        0x2::event::emit<RecordingGenreRemovedEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

