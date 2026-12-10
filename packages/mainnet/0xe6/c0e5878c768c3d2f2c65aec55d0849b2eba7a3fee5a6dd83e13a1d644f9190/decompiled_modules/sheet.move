module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet {
    public fun leaf(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: u8, arg5: u32) : vector<u8> {
        let v0 = x"00";
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        let v1 = &mut v0;
        push_be(v1, arg1, 8);
        let v2 = &mut v0;
        push_be(v2, arg2, 8);
        let v3 = &mut v0;
        push_be(v3, arg3, 8);
        0x1::vector::push_back<u8>(&mut v0, arg4);
        let v4 = &mut v0;
        push_be(v4, (arg5 as u64), 4);
        0x1::hash::sha2_256(v0)
    }

    public fun node(arg0: &vector<u8>, arg1: &vector<u8>) : vector<u8> {
        let v0 = x"01";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, *arg1);
        0x1::hash::sha2_256(v0)
    }

    fun push_be(arg0: &mut vector<u8>, arg1: u64, arg2: u8) {
        while (arg2 > 0) {
            let v0 = arg2 - 1;
            arg2 = v0;
            0x1::vector::push_back<u8>(arg0, ((arg1 >> (v0 as u8) * 8 & 255) as u8));
        };
    }

    public fun status_offered() : u8 {
        0
    }

    public fun verify(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: &vector<vector<u8>>) : bool {
        if (arg1 == 0 || arg2 >= arg1) {
            return false
        };
        let v0 = arg3;
        let v1 = 0;
        while (arg1 > 1) {
            let v2 = arg1 % 2 == 1 && arg2 == arg1 - 1;
            if (!v2) {
                if (v1 >= 0x1::vector::length<vector<u8>>(arg4)) {
                    return false
                };
                let v3 = 0x1::vector::borrow<vector<u8>>(arg4, v1);
                if (0x1::vector::length<u8>(v3) != 32) {
                    return false
                };
                let v4 = if (arg2 % 2 == 1) {
                    node(v3, &v0)
                } else {
                    node(&v0, v3)
                };
                v0 = v4;
                v1 = v1 + 1;
            };
            arg2 = arg2 / 2;
            let v5 = arg1 + 1;
            arg1 = v5 / 2;
        };
        v1 == 0x1::vector::length<vector<u8>>(arg4) && &v0 == arg0
    }

    // decompiled from Move bytecode v7
}

