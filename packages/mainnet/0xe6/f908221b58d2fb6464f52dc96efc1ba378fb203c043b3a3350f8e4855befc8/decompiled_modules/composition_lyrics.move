module 0xe6f908221b58d2fb6464f52dc96efc1ba378fb203c043b3a3350f8e4855befc8::composition_lyrics {
    struct CompositionLyricsKey has copy, drop, store {
        pos0: 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode,
    }

    struct CompositionLyricsSetEvent has copy, drop {
        composition_id: 0x2::object::ID,
        language: 0x1::string::String,
        lyrics: vector<u8>,
    }

    struct CompositionLyricsClearedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        language: 0x1::string::String,
    }

    public fun clear_lyrics(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap, arg2: 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode) {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid_mut(arg0, arg1);
        let v1 = CompositionLyricsKey{pos0: arg2};
        if (0x2::dynamic_field::exists<CompositionLyricsKey>(v0, v1)) {
            0x2::dynamic_field::remove<CompositionLyricsKey, vector<u8>>(v0, v1);
            let v2 = CompositionLyricsClearedEvent{
                composition_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg0),
                language       : 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::code(&arg2),
            };
            0x2::event::emit<CompositionLyricsClearedEvent>(v2);
        };
    }

    public fun has_lyrics(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode) : bool {
        let v0 = CompositionLyricsKey{pos0: arg1};
        0x2::dynamic_field::exists<CompositionLyricsKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid(arg0), v0)
    }

    public fun lyrics(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode) : &vector<u8> {
        assert!(has_lyrics(arg0, arg1), 0);
        let v0 = CompositionLyricsKey{pos0: arg1};
        0x2::dynamic_field::borrow<CompositionLyricsKey, vector<u8>>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid(arg0), v0)
    }

    public fun max_lyrics_length() : u64 {
        32768
    }

    public fun set_lyrics(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap, arg2: 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::LanguageCode, arg3: vector<u8>) {
        assert!(!0x1::vector::is_empty<u8>(&arg3), 1);
        assert!(0x1::vector::length<u8>(&arg3) <= 32768, 2);
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid_mut(arg0, arg1);
        let v1 = CompositionLyricsKey{pos0: arg2};
        if (0x2::dynamic_field::exists<CompositionLyricsKey>(v0, v1)) {
            let v2 = 0x2::dynamic_field::borrow_mut<CompositionLyricsKey, vector<u8>>(v0, v1);
            if (*v2 == arg3) {
                return
            };
            *v2 = arg3;
        } else {
            0x2::dynamic_field::add<CompositionLyricsKey, vector<u8>>(v0, v1, arg3);
        };
        let v3 = CompositionLyricsSetEvent{
            composition_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg0),
            language       : 0x69f2d3ee6b5ca1779749b5444d2e42dc7b85a1627d880985fad28f028dd154ea::language_code::code(&arg2),
            lyrics         : arg3,
        };
        0x2::event::emit<CompositionLyricsSetEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

