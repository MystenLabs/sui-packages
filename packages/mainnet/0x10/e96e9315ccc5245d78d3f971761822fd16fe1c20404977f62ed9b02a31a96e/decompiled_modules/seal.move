module 0x10e96e9315ccc5245d78d3f971761822fd16fe1c20404977f62ed9b02a31a96e::seal {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0x10e96e9315ccc5245d78d3f971761822fd16fe1c20404977f62ed9b02a31a96e::record_audience::RecordAudience, arg2: &0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0x10e96e9315ccc5245d78d3f971761822fd16fe1c20404977f62ed9b02a31a96e::record_audience::RecordAudience>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        0x2::bcs::peel_u256(&mut v0);
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 0);
        assert!(0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 1);
        assert!(0x10e96e9315ccc5245d78d3f971761822fd16fe1c20404977f62ed9b02a31a96e::record_audience::admits(arg1, 0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::release_id(arg2), 0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::edition(arg2), 0xa289e200a0f436017b305c69fbb590b81f3d1c201ce418c3fc575f7b650e0b2c::record_access::number(arg2)), 2);
    }

    // decompiled from Move bytecode v7
}

