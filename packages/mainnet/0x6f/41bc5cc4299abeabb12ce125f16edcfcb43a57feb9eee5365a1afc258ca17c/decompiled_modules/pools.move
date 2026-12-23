module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools {
    struct MythicPool has store {
        left: vector<vector<u64>>,
    }

    public(friend) fun draw(arg0: &mut MythicPool, arg1: u64) : vector<u8> {
        let v0 = random_words(arg1);
        let v1 = b"";
        let v2 = 0;
        while (v2 < 5) {
            let v3 = &mut v1;
            let v4 = 0;
            let v5 = 0x1::vector::borrow<vector<u64>>(&arg0.left, v2);
            let v6 = 0;
            while (v6 < 0x1::vector::length<u64>(v5)) {
                v4 = v4 + *0x1::vector::borrow<u64>(v5, v6);
                v6 = v6 + 1;
            };
            assert!(v4 > 0, 90);
            let v7 = pick(0x1::vector::borrow<vector<u64>>(&arg0.left, v2), v4, *0x1::vector::borrow<u64>(&v0, v2));
            let v8 = 0x1::vector::borrow_mut<u64>(0x1::vector::borrow_mut<vector<u64>>(&mut arg0.left, v2), (v7 as u64));
            *v8 = *v8 - 1;
            0x1::vector::push_back<u8>(v3, v7);
            v2 = v2 + 1;
        };
        v1
    }

    public(friend) fun new() : MythicPool {
        MythicPool{left: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::trait_tables::mythic()}
    }

    public(friend) fun pick(arg0: &vector<u64>, arg1: u64, arg2: u64) : u8 {
        let v0 = arg2 % arg1;
        let v1 = 0;
        loop {
            let v2 = *0x1::vector::borrow<u64>(arg0, v1);
            if (v0 < v2) {
                break
            };
            v0 = v0 - v2;
            v1 = v1 + 1;
        };
        (v1 as u8)
    }

    public(friend) fun put_back(arg0: &mut MythicPool, arg1: vector<u8>) {
        let v0 = 0;
        while (v0 < 5) {
            let v1 = 0x1::vector::borrow_mut<u64>(0x1::vector::borrow_mut<vector<u64>>(&mut arg0.left, v0), (*0x1::vector::borrow<u8>(&arg1, v0) as u64));
            *v1 = *v1 + 1;
            v0 = v0 + 1;
        };
    }

    public(friend) fun random_words(arg0: u64) : vector<u64> {
        let v0 = 0x1::bcs::to_bytes<u64>(&arg0);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 7) {
            0x1::vector::push_back<u64>(&mut v1, ((0x2::address::to_u256(0x2::address::from_bytes(0x2::hash::blake2b256(&v0))) >> ((32 * v2) as u8) & 4294967295) as u64));
            v2 = v2 + 1;
        };
        v1
    }

    // decompiled from Move bytecode v7
}

