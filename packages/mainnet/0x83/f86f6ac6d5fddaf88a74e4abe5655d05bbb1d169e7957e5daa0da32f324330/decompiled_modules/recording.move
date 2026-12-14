module 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording {
    struct Recording has key {
        id: 0x2::object::UID,
        composition_id: 0x2::object::ID,
    }

    struct RecordingAdminCap has store, key {
        id: 0x2::object::UID,
        recording_id: 0x2::object::ID,
    }

    struct RecordingAdminCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordingCreatedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        recording_admin_cap_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
    }

    public fun new(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &mut 0x2::tx_context::TxContext) : (Recording, RecordingAdminCap) {
        let v0 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0);
        let v1 = Recording{
            id             : 0x2::object::new(arg1),
            composition_id : v0,
        };
        let v2 = RecordingAdminCapKey{dummy_field: false};
        let v3 = RecordingAdminCap{
            id           : 0x2::derived_object::claim<RecordingAdminCapKey>(&mut v1.id, v2),
            recording_id : 0x2::object::id<Recording>(&v1),
        };
        let v4 = RecordingCreatedEvent{
            recording_id           : 0x2::object::id<Recording>(&v1),
            recording_admin_cap_id : 0x2::object::id<RecordingAdminCap>(&v3),
            composition_id         : v0,
        };
        0x2::event::emit<RecordingCreatedEvent>(v4);
        (v1, v3)
    }

    public fun composition_id(arg0: &Recording) : 0x2::object::ID {
        arg0.composition_id
    }

    public fun recording_admin_cap_recording_id(arg0: &RecordingAdminCap) : 0x2::object::ID {
        arg0.recording_id
    }

    public fun share(arg0: Recording) {
        0x2::transfer::share_object<Recording>(arg0);
    }

    public fun uid(arg0: &Recording) : &0x2::object::UID {
        &arg0.id
    }

    public fun uid_mut(arg0: &mut Recording, arg1: &RecordingAdminCap) : &mut 0x2::object::UID {
        assert!(arg1.recording_id == 0x2::object::id<Recording>(arg0), 0);
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

