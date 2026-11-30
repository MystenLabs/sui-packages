module 0xf9b38de53e1ef1fbfbaed9f89b41bcccf647b311e038eeac0c4d30887a445da0::release_genre {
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

    public fun add_genre(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::ReleaseAdminCap, arg2: &0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::Genre) {
        let v0 = 0x2::object::id<0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::Genre>(arg2);
        let v1 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid_mut(arg0, arg1);
        let v2 = ReleaseGenreKey{pos0: v0};
        assert!(!0x2::dynamic_field::exists<ReleaseGenreKey>(v1, v2), 0);
        let v3 = ReleaseGenreKey{pos0: v0};
        0x2::dynamic_field::add<ReleaseGenreKey, bool>(v1, v3, true);
        let v4 = ReleaseGenreAddedEvent{
            release_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release>(arg0),
            genre_id   : v0,
            genre_name : *0xb68cda8807728abf98cfde2bbf2531e910a81ff3338692b6eab4953cb88ea2e::genre::name(arg2),
        };
        0x2::event::emit<ReleaseGenreAddedEvent>(v4);
    }

    public fun has_genre(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg1: 0x2::object::ID) : bool {
        let v0 = ReleaseGenreKey{pos0: arg1};
        0x2::dynamic_field::exists<ReleaseGenreKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid(arg0), v0)
    }

    public fun remove_genre(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::ReleaseAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::uid_mut(arg0, arg1);
        let v1 = ReleaseGenreKey{pos0: arg2};
        assert!(0x2::dynamic_field::exists<ReleaseGenreKey>(v0, v1), 1);
        let v2 = ReleaseGenreKey{pos0: arg2};
        0x2::dynamic_field::remove<ReleaseGenreKey, bool>(v0, v2);
        let v3 = ReleaseGenreRemovedEvent{
            release_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release>(arg0),
            genre_id   : arg2,
        };
        0x2::event::emit<ReleaseGenreRemovedEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

