module 0x80f85ed65ba3add3992503bb8c39d05dd072db00e58c43e55c1cf4e6e90939c5::recording_master {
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

    public fun add_master<T0, T1: drop + store, T2: drop + store>(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2>) {
        let v0 = 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::blob_id(0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::data<T0, T1, T2>(&arg2));
        let v1 = RecordingMasterKey{pos0: v0};
        let v2 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        assert!(!0x2::dynamic_field::exists<RecordingMasterKey>(v2, v1), 1);
        0x2::dynamic_field::add<RecordingMasterKey, 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2>>(v2, v1, arg2);
        let v3 = RecordingMasterAddedEvent<T0, T1, T2>{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            blob_id      : v0,
        };
        0x2::event::emit<RecordingMasterAddedEvent<T0, T1, T2>>(v3);
    }

    public fun has_master(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: u256) : bool {
        let v0 = RecordingMasterKey{pos0: arg1};
        0x2::dynamic_field::exists<RecordingMasterKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    public fun master<T0, T1: drop + store, T2: drop + store>(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: u256) : &0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2> {
        assert!(has_master(arg0, arg1), 0);
        let v0 = RecordingMasterKey{pos0: arg1};
        0x2::dynamic_field::borrow<RecordingMasterKey, 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2>>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    public fun remove_master<T0, T1: drop + store, T2: drop + store>(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: u256) : 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2> {
        let v0 = RecordingMasterKey{pos0: arg2};
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        assert!(0x2::dynamic_field::exists<RecordingMasterKey>(v1, v0), 0);
        let v2 = 0x2::dynamic_field::remove<RecordingMasterKey, 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::Audio<T0, T1, T2>>(v1, v0);
        let v3 = RecordingMasterRemovedEvent<T0, T1, T2>{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            blob_id      : arg2,
        };
        0x2::event::emit<RecordingMasterRemovedEvent<T0, T1, T2>>(v3);
        v2
    }

    // decompiled from Move bytecode v7
}

