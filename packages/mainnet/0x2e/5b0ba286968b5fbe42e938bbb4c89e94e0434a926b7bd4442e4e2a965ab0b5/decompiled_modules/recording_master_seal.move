module 0x2e5b0ba286968b5fbe42e938bbb4c89e94e0434a926b7bd4442e4e2a965ab0b5::recording_master_seal {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap) {
        assert!(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::recording_admin_cap_recording_id(arg2) == 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1), 3);
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 1);
        assert!(0x6b0e9543a22fa8a95275c3e2f0eb4dd34faad7a9893534c62d810722ecec7a3c::recording_master::has_master(arg1, 0x2::bcs::peel_u256(&mut v0)), 2);
    }

    // decompiled from Move bytecode v7
}

