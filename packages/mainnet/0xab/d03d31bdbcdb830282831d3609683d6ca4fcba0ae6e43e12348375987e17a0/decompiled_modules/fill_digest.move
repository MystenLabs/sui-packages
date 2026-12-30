module 0xabd03d31bdbcdb830282831d3609683d6ca4fcba0ae6e43e12348375987e17a0::fill_digest {
    public(friend) fun coin_type_word<T0>() : u256 {
        let v0 = 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()));
        0x2::address::to_u256(0x2::address::from_bytes(0x2::hash::keccak256(&v0)))
    }

    public(friend) fun message(arg0: address, arg1: u256, arg2: address, arg3: u256, arg4: u64, arg5: u64, arg6: u256, arg7: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 30164006928362861766643085146713293972616502233061257840894389458209353389984);
        0x1::vector::push_back<u256>(v1, 2100000784);
        0x1::vector::push_back<u256>(v1, 0x2::address::to_u256(arg0));
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, 0x2::address::to_u256(arg2));
        0x1::vector::push_back<u256>(v1, arg3);
        0x1::vector::push_back<u256>(v1, (arg4 as u256));
        0x1::vector::push_back<u256>(v1, (arg5 as u256));
        0x1::vector::push_back<u256>(v1, arg6);
        0x1::vector::push_back<u256>(v1, (arg7 as u256));
        let v2 = b"";
        0x1::vector::reverse<u256>(&mut v0);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u256>(&v0)) {
            0x1::vector::append<u8>(&mut v2, 0x2::address::to_bytes(0x2::address::from_u256(0x1::vector::pop_back<u256>(&mut v0))));
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u256>(v0);
        v2
    }

    public(friend) fun recover_signer(arg0: &vector<u8>, arg1: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 65 && *0x1::vector::borrow<u8>(arg0, 64) <= 1, 100);
        assert!(0x2::address::to_u256(0x2::address::from_bytes(slice(arg0, 32, 64))) <= 57896044618658097711785492504343953926418782139537452191302581570759080747168, 100);
        let v0 = 0x2::ecdsa_k1::secp256k1_ecrecover(arg0, arg1, 0);
        let v1 = 0x2::ecdsa_k1::decompress_pubkey(&v0);
        let v2 = slice(&v1, 1, 65);
        let v3 = 0x2::hash::keccak256(&v2);
        slice(&v3, 12, 32)
    }

    fun slice(arg0: &vector<u8>, arg1: u64, arg2: u64) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < arg2 - arg1) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, arg1 + v1));
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

