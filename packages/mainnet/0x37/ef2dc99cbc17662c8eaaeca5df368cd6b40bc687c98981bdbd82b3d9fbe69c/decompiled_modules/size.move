module 0x37ef2dc99cbc17662c8eaaeca5df368cd6b40bc687c98981bdbd82b3d9fbe69c::size {
    fun any_true(arg0: &vector<bool>) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<bool>(arg0)) {
            if (*0x1::vector::borrow<bool>(arg0, v0)) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun pick(arg0: vector<u64>, arg1: vector<u64>, arg2: vector<vector<bool>>, arg3: u64) : u64 {
        let v0 = 0x1::vector::length<u64>(&arg0);
        let v1 = if (v0 > 0) {
            if (0x1::vector::length<u64>(&arg1) == v0) {
                0x1::vector::length<vector<bool>>(&arg2) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 2);
        let v2 = 0;
        let v3 = false;
        let v4 = 0;
        while (v4 < v0) {
            let v5 = *0x1::vector::borrow<u64>(&arg0, v4);
            let v6 = *0x1::vector::borrow<u64>(&arg1, v4);
            if (!any_true(0x1::vector::borrow<vector<bool>>(&arg2, v4)) && v6 > v5) {
                let v7 = v6 - v5;
                if (v7 >= arg3 && (!v3 || v7 > 0)) {
                    v2 = v5;
                    v3 = true;
                };
            };
            v4 = v4 + 1;
        };
        assert!(v3, 1);
        v2
    }

    // decompiled from Move bytecode v7
}

