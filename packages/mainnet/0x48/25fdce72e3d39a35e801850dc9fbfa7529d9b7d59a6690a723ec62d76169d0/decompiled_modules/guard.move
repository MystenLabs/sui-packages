module 0x4825fdce72e3d39a35e801850dc9fbfa7529d9b7d59a6690a723ec62d76169d0::guard {
    public fun assert_navi_position(arg0: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: address, arg2: vector<u8>, arg3: vector<u256>, arg4: vector<u256>) {
        let v0 = 0x1::vector::length<u8>(&arg2);
        let v1 = if (v0 > 0) {
            if (0x1::vector::length<u256>(&arg3) == v0) {
                0x1::vector::length<u256>(&arg4) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 2);
        let v2 = 0;
        while (v2 < v0) {
            let (v3, v4) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg0, *0x1::vector::borrow<u8>(&arg2, v2), arg1);
            assert!(v4 >= *0x1::vector::borrow<u256>(&arg3, v2) && v3 <= *0x1::vector::borrow<u256>(&arg4, v2), 1);
            v2 = v2 + 1;
        };
    }

    // decompiled from Move bytecode v7
}

