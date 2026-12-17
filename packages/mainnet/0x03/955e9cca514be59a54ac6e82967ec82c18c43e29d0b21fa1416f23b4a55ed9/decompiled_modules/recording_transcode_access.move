module 0x3955e9cca514be59a54ac6e82967ec82c18c43e29d0b21fa1416f23b4a55ed9::recording_transcode_access {
    fun assert_identity<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::peel_u256(&mut v0);
        let v3 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v3), 1);
        assert!(0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::has_transcode(arg1, v2), 2);
        assert!(0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::blob_id(0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::data<T0>(0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::transcode<T0>(arg1, v2))) == 0x2::bcs::peel_u256(&mut v0), 3);
    }

    entry fun seal_approve_owner<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap) {
        assert!(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1), 6);
        assert_identity<T0>(arg0, arg1);
    }

    entry fun seal_approve_record<T0>(arg0: vector<u8>, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        assert_identity<T0>(arg0, arg1);
        assert!(0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 4);
        assert!(0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::claimed_epoch(arg2) == 0x2::tx_context::epoch(arg3), 7);
        assert!(0x3bcd064395b62c813290bca771571191b97622abc218f9f1ea0bf5bf9369fc03::release_license::has_release_authorization(arg1, 0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::release_id(arg2)), 5);
    }

    // decompiled from Move bytecode v7
}

