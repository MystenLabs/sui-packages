module 0xd31fe1c26ec2983c2fe61f3c6c25044825df058ef181061d897e188fc4c2f9df::recording_transcode_access {
    fun assert_identity<T0>(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::peel_u256(&mut v0);
        let v3 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v3), 1);
        assert!(0x95fde504f827ef4694397dd141bcfc6dbf17c38749200979efb269198f5cecc8::recording_transcode::has_transcode(arg1, v2), 2);
        assert!(0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::blob_id(0x95fde504f827ef4694397dd141bcfc6dbf17c38749200979efb269198f5cecc8::recording_transcode::data<T0>(0x95fde504f827ef4694397dd141bcfc6dbf17c38749200979efb269198f5cecc8::recording_transcode::transcode<T0>(arg1, v2))) == 0x2::bcs::peel_u256(&mut v0), 3);
    }

    entry fun seal_approve_owner<T0>(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap) {
        assert!(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1), 6);
        assert_identity<T0>(arg0, arg1);
    }

    entry fun seal_approve_record<T0>(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        assert_identity<T0>(arg0, arg1);
        assert!(0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 4);
        assert!(0x779c31ddfbb43ec6097a5b50a677a49623456c9cbeb8e5c56f612c34ee3e1f1::release_license::has_release_authorization(arg1, 0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::release_id(arg2)), 5);
    }

    // decompiled from Move bytecode v7
}

