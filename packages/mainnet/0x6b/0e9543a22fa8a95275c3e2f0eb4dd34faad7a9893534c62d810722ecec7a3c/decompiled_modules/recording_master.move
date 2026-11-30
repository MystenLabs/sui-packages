module 0x6b0e9543a22fa8a95275c3e2f0eb4dd34faad7a9893534c62d810722ecec7a3c::recording_master {
    struct RecordingMasterKey has copy, drop, store {
        pos0: u256,
    }

    struct RecordingMasterAddedEvent<phantom T0, phantom T1, phantom T2> has copy, drop {
        recording_id: 0x2::object::ID,
        blob_id: u256,
    }

    struct RecordingMasterRemovedEvent<phantom T0, phantom T1, phantom T2> has copy, drop {
        recording_id: 0x2::object::ID,
        blob_id: u256,
    }

    public fun add_master<T0, T1: drop + store, T2: drop + store>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: 0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2>) {
        let v0 = 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::blob_id(0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::data<T0, T1, T2>(&arg2));
        let v1 = RecordingMasterKey{pos0: v0};
        let v2 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        assert!(!0x2::dynamic_field::exists<RecordingMasterKey>(v2, v1), 1);
        0x2::dynamic_field::add<RecordingMasterKey, 0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2>>(v2, v1, arg2);
        let v3 = RecordingMasterAddedEvent<T0, T1, T2>{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            blob_id      : v0,
        };
        0x2::event::emit<RecordingMasterAddedEvent<T0, T1, T2>>(v3);
    }

    public fun has_master(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : bool {
        let v0 = RecordingMasterKey{pos0: arg1};
        0x2::dynamic_field::exists<RecordingMasterKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    public fun master<T0, T1: drop + store, T2: drop + store>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: u256) : &0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2> {
        assert!(has_master(arg0, arg1), 0);
        let v0 = RecordingMasterKey{pos0: arg1};
        0x2::dynamic_field::borrow<RecordingMasterKey, 0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2>>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    public fun remove_master<T0, T1: drop + store, T2: drop + store>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: u256) : 0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2> {
        let v0 = RecordingMasterKey{pos0: arg2};
        let v1 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        assert!(0x2::dynamic_field::exists<RecordingMasterKey>(v1, v0), 0);
        let v2 = 0x2::dynamic_field::remove<RecordingMasterKey, 0x4eec45b7624d50d65da8d4e68674ea03497e2f22351d1f6075f2844a41078468::audio::Audio<T0, T1, T2>>(v1, v0);
        let v3 = RecordingMasterRemovedEvent<T0, T1, T2>{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            blob_id      : arg2,
        };
        0x2::event::emit<RecordingMasterRemovedEvent<T0, T1, T2>>(v3);
        v2
    }

    // decompiled from Move bytecode v7
}

