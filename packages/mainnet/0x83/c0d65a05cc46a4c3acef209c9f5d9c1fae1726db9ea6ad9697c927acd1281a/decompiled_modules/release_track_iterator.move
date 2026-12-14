module 0x83c0d65a05cc46a4c3acef209c9f5d9c1fae1726db9ea6ad9697c927acd1281a::release_track_iterator {
    struct ReleaseTrackIterator<phantom T0> {
        release_id: 0x2::object::ID,
        recording_ids: vector<0x2::object::ID>,
        position: u8,
    }

    public fun finish<T0: drop>(arg0: ReleaseTrackIterator<T0>, arg1: T0) {
        let ReleaseTrackIterator {
            release_id    : _,
            recording_ids : v1,
            position      : v2,
        } = arg0;
        let v3 = v1;
        assert!((v2 as u64) == 0x1::vector::length<0x2::object::ID>(&v3), 1);
    }

    public fun new<T0: drop>(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: T0) : ReleaseTrackIterator<T0> {
        ReleaseTrackIterator<T0>{
            release_id    : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg0),
            recording_ids : *0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::recording_ids(arg0),
            position      : 0,
        }
    }

    public fun next<T0: drop>(arg0: &mut ReleaseTrackIterator<T0>, arg1: T0) : 0x2::object::ID {
        assert!((arg0.position as u64) < 0x1::vector::length<0x2::object::ID>(&arg0.recording_ids), 0);
        arg0.position = arg0.position + 1;
        *0x1::vector::borrow<0x2::object::ID>(&arg0.recording_ids, (arg0.position as u64))
    }

    public fun position<T0>(arg0: &ReleaseTrackIterator<T0>) : u8 {
        arg0.position
    }

    public fun release_id<T0>(arg0: &ReleaseTrackIterator<T0>) : 0x2::object::ID {
        arg0.release_id
    }

    public fun remaining<T0>(arg0: &ReleaseTrackIterator<T0>) : u8 {
        (0x1::vector::length<0x2::object::ID>(&arg0.recording_ids) as u8) - arg0.position
    }

    // decompiled from Move bytecode v7
}

