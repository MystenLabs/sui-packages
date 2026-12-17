module 0x22a937c0edd708e7e4ceeec6b0a2f716c48f80371ebbed072b10297ae436a42::seal {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0x22a937c0edd708e7e4ceeec6b0a2f716c48f80371ebbed072b10297ae436a42::record_audience::RecordAudience, arg2: &0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::RecordAccess, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::object::id<0x22a937c0edd708e7e4ceeec6b0a2f716c48f80371ebbed072b10297ae436a42::record_audience::RecordAudience>(arg1);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::object::id_to_address(&v1), 0);
        0x2::bcs::peel_u256(&mut v0);
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 0);
        assert!(0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::owner(arg2) == 0x2::tx_context::sender(arg3), 1);
        assert!(0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::claimed_epoch(arg2) == 0x2::tx_context::epoch(arg3), 3);
        assert!(0x22a937c0edd708e7e4ceeec6b0a2f716c48f80371ebbed072b10297ae436a42::record_audience::admits(arg1, 0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::release_id(arg2), 0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::edition(arg2), 0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access::number(arg2)), 2);
    }

    // decompiled from Move bytecode v7
}

