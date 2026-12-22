module 0xf332e48e1c3ca49e806ebd3cbca0fdb6de213f5906503cffdd7d74a9f28da3e1::coin_check {
    public(friend) fun is_unregulated<T0>(arg0: &0x2::coin_registry::Currency<T0>) : bool {
        let v0 = 0x2::bcs::new(0x2::bcs::to_bytes<0x2::coin_registry::Currency<T0>>(arg0));
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_u8(&mut v0);
        let v1 = 0;
        while (v1 < 4) {
            0x2::bcs::peel_vec_u8(&mut v0);
            v1 = v1 + 1;
        };
        if (0x2::bcs::peel_u8(&mut v0) == 1) {
            if (0x2::bcs::peel_u8(&mut v0) == 2) {
                0x2::bcs::peel_u8(&mut v0) == 1
            } else {
                false
            }
        } else {
            false
        }
    }

    // decompiled from Move bytecode v7
}

