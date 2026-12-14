module 0xd907a2b9dee93799db8f5d6e9667d15ca5224d5ee2bb22660fb0230965770c95::recording_master_seal {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap) {
        assert!(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1), 3);
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 1);
        assert!(0x80f85ed65ba3add3992503bb8c39d05dd072db00e58c43e55c1cf4e6e90939c5::recording_master::has_master(arg1, 0x2::bcs::peel_u256(&mut v0)), 2);
    }

    // decompiled from Move bytecode v7
}

