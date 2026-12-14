module 0xb3abffd8748c9c1b811e38a6c5e16c2fac93150f59ca6ef698af81a87b6ae85c::owner_only {
    entry fun seal_approve(arg0: vector<u8>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg0) == 65, 0);
        let v0 = 0x2::bcs::new(arg0);
        assert!(0x2::bcs::peel_u8(&mut v0) == 1, 1);
        let v1 = 0;
        while (v1 < 32) {
            0x2::bcs::peel_u8(&mut v0);
            v1 = v1 + 1;
        };
        let v2 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v2), 0);
        assert!(0x2::bcs::peel_address(&mut v0) == 0x2::tx_context::sender(arg1), 2);
    }

    // decompiled from Move bytecode v6
}

