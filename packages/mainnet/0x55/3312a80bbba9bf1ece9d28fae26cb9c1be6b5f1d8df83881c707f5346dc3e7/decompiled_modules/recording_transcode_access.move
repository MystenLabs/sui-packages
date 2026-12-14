module 0x553312a80bbba9bf1ece9d28fae26cb9c1be6b5f1d8df83881c707f5346dc3e7::recording_transcode_access {
    fun assert_identity<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::peel_u256(&mut v0);
        let v3 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v3), 1);
        assert!(0xa9ed6c02f1b8aafad59e12c59b701c9a97d365104e0693a7b3e79056c7b23f6::recording_transcode::has_transcode(arg1, v2), 2);
        assert!(0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::blob_id(0xa9ed6c02f1b8aafad59e12c59b701c9a97d365104e0693a7b3e79056c7b23f6::recording_transcode::data<T0>(0xa9ed6c02f1b8aafad59e12c59b701c9a97d365104e0693a7b3e79056c7b23f6::recording_transcode::transcode<T0>(arg1, v2))) == 0x2::bcs::peel_u256(&mut v0), 3);
    }

    entry fun seal_approve_owner<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap) {
        assert!(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1), 6);
        assert_identity<T0>(arg0, arg1);
    }

    entry fun seal_approve_record<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        assert_identity<T0>(arg0, arg1);
        assert!(0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 4);
        assert!(0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::claimed_epoch(arg2) == 0x2::tx_context::epoch(arg3), 7);
        assert!(0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::has_release_authorization(arg1, 0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::release_id(arg2)), 5);
    }

    // decompiled from Move bytecode v7
}

