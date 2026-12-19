module 0x3bf7f842dbb18ece255190510b53659d5d413c4b1fe13c13cd5ee0d09c1f0280::payload {
    fun append_be(arg0: &mut vector<u8>, arg1: u256, arg2: u8) {
        while (arg2 > 0) {
            let v0 = arg2 - 1;
            arg2 = v0;
            0x1::vector::push_back<u8>(arg0, ((arg1 >> 8 * v0 & 255) as u8));
        };
    }

    fun append_u128(arg0: &mut vector<u8>, arg1: u128) {
        append_be(arg0, (arg1 as u256), 16);
    }

    fun append_u16(arg0: &mut vector<u8>, arg1: u16) {
        append_be(arg0, (arg1 as u256), 2);
    }

    fun append_u64(arg0: &mut vector<u8>, arg1: u64) {
        append_be(arg0, (arg1 as u256), 8);
    }

    public fun bound_hook_data(arg0: address, arg1: u64, arg2: address, arg3: u64, arg4: u64, arg5: u128, arg6: u64) : vector<u8> {
        let v0 = hook_data(arg0, arg1, arg2);
        let v1 = &mut v0;
        append_u64(v1, arg3);
        let v2 = &mut v0;
        append_u64(v2, arg4);
        let v3 = &mut v0;
        append_u128(v3, arg5);
        let v4 = &mut v0;
        append_u64(v4, arg6);
        v0
    }

    public fun bound_hook_data_len() : u64 {
        112
    }

    public fun cctp_nonce(arg0: &vector<u8>) : u256 {
        assert!(0x1::vector::length<u8>(arg0) >= 148, 2);
        read_be(arg0, 12, 32)
    }

    public fun compose_payload(arg0: u64, arg1: address, arg2: u64, arg3: u128, arg4: u64) : vector<u8> {
        let v0 = b"";
        let v1 = &mut v0;
        append_u64(v1, arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg1));
        let v2 = &mut v0;
        append_u64(v2, arg2);
        let v3 = &mut v0;
        append_u128(v3, arg3);
        let v4 = &mut v0;
        append_u64(v4, arg4);
        v0
    }

    public fun compose_payload_len() : u64 {
        72
    }

    public fun decode_bound_hook_data(arg0: &vector<u8>) : (address, u64, address, u64, u64, u128, u64) {
        assert!(0x1::vector::length<u8>(arg0) == 112, 2);
        (read_address(arg0, 0), (read_be(arg0, 32, 8) as u64), read_address(arg0, 40), (read_be(arg0, 72, 8) as u64), (read_be(arg0, 80, 8) as u64), (read_be(arg0, 88, 16) as u128), (read_be(arg0, 104, 8) as u64))
    }

    public fun decode_burn_body(arg0: &vector<u8>) : (address, u256, address, u256, vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) >= 228, 3);
        let v0 = b"";
        let v1 = 228;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, v1));
            v1 = v1 + 1;
        };
        (read_address(arg0, 36), read_be(arg0, 68, 32), read_address(arg0, 100), read_be(arg0, 164, 32), v0)
    }

    public fun decode_compose_payload(arg0: &vector<u8>) : (u64, address, u64, u128, u64) {
        assert!(0x1::vector::length<u8>(arg0) == 72, 2);
        ((read_be(arg0, 0, 8) as u64), read_address(arg0, 8), (read_be(arg0, 40, 8) as u64), (read_be(arg0, 48, 16) as u128), (read_be(arg0, 64, 8) as u64))
    }

    public fun decode_hook_data(arg0: &vector<u8>) : (address, u64, address) {
        assert!(0x1::vector::length<u8>(arg0) == 72, 2);
        (read_address(arg0, 0), (read_be(arg0, 32, 8) as u64), read_address(arg0, 40))
    }

    public fun hook_data(arg0: address, arg1: u64, arg2: address) : vector<u8> {
        let v0 = 0x2::address::to_bytes(arg0);
        let v1 = &mut v0;
        append_u64(v1, arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg2));
        v0
    }

    public fun hook_data_len() : u64 {
        72
    }

    public fun lz_compose_options(arg0: u128) : vector<u8> {
        lz_compose_options_with_value(arg0, 0)
    }

    public fun lz_compose_options_with_value(arg0: u128, arg1: u128) : vector<u8> {
        if (arg0 == 0) {
            return b""
        };
        let v0 = b"";
        let v1 = &mut v0;
        append_u16(v1, 3);
        0x1::vector::push_back<u8>(&mut v0, 1);
        let v2 = &mut v0;
        let v3 = if (arg1 == 0) {
            19
        } else {
            35
        };
        append_u16(v2, v3);
        0x1::vector::push_back<u8>(&mut v0, 3);
        let v4 = &mut v0;
        append_u16(v4, 0);
        let v5 = &mut v0;
        append_u128(v5, arg0);
        if (arg1 != 0) {
            let v6 = &mut v0;
            append_u128(v6, arg1);
        };
        v0
    }

    fun read_address(arg0: &vector<u8>, arg1: u64) : address {
        0x2::address::from_u256(read_be(arg0, arg1, 32))
    }

    fun read_be(arg0: &vector<u8>, arg1: u64, arg2: u64) : u256 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < arg2) {
            let v2 = v0 << 8;
            v0 = v2 | (*0x1::vector::borrow<u8>(arg0, arg1 + v1) as u256);
            v1 = v1 + 1;
        };
        v0
    }

    public fun ref_sqrt_price_usdc_per_token(arg0: u128, arg1: bool) : u128 {
        assert!(arg0 > 0, 1);
        if (arg1) {
            return arg0
        };
        let v0 = 340282366920938463463374607431768211456 / (arg0 as u256);
        assert!(v0 <= 340282366920938463463374607431768211455, 0);
        (v0 as u128)
    }

    // decompiled from Move bytecode v7
}

