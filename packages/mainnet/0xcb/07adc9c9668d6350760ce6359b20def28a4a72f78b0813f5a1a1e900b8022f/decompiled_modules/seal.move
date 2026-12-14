module 0xcb07adc9c9668d6350760ce6359b20def28a4a72f78b0813f5a1a1e900b8022f::seal {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0xcb07adc9c9668d6350760ce6359b20def28a4a72f78b0813f5a1a1e900b8022f::record_audience::RecordAudience, arg2: &0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0xcb07adc9c9668d6350760ce6359b20def28a4a72f78b0813f5a1a1e900b8022f::record_audience::RecordAudience>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        0x2::bcs::peel_u256(&mut v0);
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 0);
        assert!(0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 1);
        assert!(0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::claimed_epoch(arg2) == 0x2::tx_context::epoch(arg3), 3);
        assert!(0xcb07adc9c9668d6350760ce6359b20def28a4a72f78b0813f5a1a1e900b8022f::record_audience::admits(arg1, 0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::release_id(arg2), 0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::edition(arg2), 0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access::number(arg2)), 2);
    }

    // decompiled from Move bytecode v7
}

