module 0x2544bd879cc692ceb3b895dc7a23981e1fdb6064889d6aeeb0726bca9e9c1bc0::recording_genre {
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

    public fun add_genre(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: &0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::Genre) {
        let v0 = 0x2::object::id<0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::Genre>(arg2);
        let v1 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        let v2 = RecordingGenreKey{pos0: v0};
        assert!(!0x2::dynamic_field::exists<RecordingGenreKey>(v1, v2), 0);
        let v3 = RecordingGenreKey{pos0: v0};
        0x2::dynamic_field::add<RecordingGenreKey, bool>(v1, v3, true);
        let v4 = RecordingGenreAddedEvent{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            genre_id     : v0,
            genre_name   : *0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::name(arg2),
        };
        0x2::event::emit<RecordingGenreAddedEvent>(v4);
    }

    public fun has_genre(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: 0x2::object::ID) : bool {
        let v0 = RecordingGenreKey{pos0: arg1};
        0x2::dynamic_field::exists<RecordingGenreKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    public fun remove_genre(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        let v1 = RecordingGenreKey{pos0: arg2};
        assert!(0x2::dynamic_field::exists<RecordingGenreKey>(v0, v1), 1);
        let v2 = RecordingGenreKey{pos0: arg2};
        0x2::dynamic_field::remove<RecordingGenreKey, bool>(v0, v2);
        let v3 = RecordingGenreRemovedEvent{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            genre_id     : arg2,
        };
        0x2::event::emit<RecordingGenreRemovedEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

