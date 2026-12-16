module 0x4d58d65a0e91f3487617a8cebdd2c83b7e6490f4515e981e51701fabc618a0a::executor {
    public fun range_out(arg0: u128, arg1: u128, arg2: u32, arg3: bool, arg4: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 >= 1000000
        };
        if (v0) {
            return 0
        };
        let v1 = (arg4 as u256) * (1000000 - (arg2 as u256)) / 1000000;
        let v2 = (arg0 as u256);
        let v3 = (arg1 as u256);
        let v4 = if (arg3) {
            let v5 = v2 * v1;
            if (v5 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 / v2) {
                return 0
            };
            v2 * v5 / ((v3 << 64) + v2 * v1) * v3 >> 64
        } else {
            let v6 = (v1 << 64) / v3;
            if (v2 + v6 > 340282366920938463463374607431768211455) {
                return 0
            };
            (v6 * v3 << 64) / v2 * (v2 + v6)
        };
        if (v4 > 18446744073709551615) {
            0
        } else {
            (v4 as u64)
        }
    }

    public fun select(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        assert!(arg1 >= 5000001, 0);
        let (v0, v1) = sizes(arg0);
        let v2 = surplus(v0, arg3);
        let v3 = surplus(v1, arg4);
        let v4 = 0x1::u64::max(0x1::u64::max(surplus(arg0, arg2), v2), v3);
        assert!(v4 >= arg1, 1);
        if (v4 == v3) {
            v1
        } else if (v4 == v2) {
            v0
        } else {
            arg0
        }
    }

    public fun settle(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = if (arg1 > 0) {
            if (arg1 <= 100000000000) {
                arg2 >= 5000001
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 0);
        assert!(surplus(arg1, 0x2::coin::value<0x2::sui::SUI>(&arg0)) >= arg2, 2);
        0x2::coin::send_funds<0x2::sui::SUI>(arg0, 0x2::tx_context::sender(arg3));
        0x2::coin::split<0x2::sui::SUI>(&mut arg0, arg1, arg3)
    }

    public fun sizes(arg0: u64) : (u64, u64) {
        assert!(arg0 >= 4 && arg0 <= 100000000000, 0);
        (arg0 * 3 / 4, arg0 / 2)
    }

    fun surplus(arg0: u64, arg1: u64) : u64 {
        if (arg1 > arg0) {
            arg1 - arg0
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

