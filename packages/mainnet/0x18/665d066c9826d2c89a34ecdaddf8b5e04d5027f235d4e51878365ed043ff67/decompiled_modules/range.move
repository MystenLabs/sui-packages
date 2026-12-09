module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::range {
    public fun around(arg0: u32, arg1: u32, arg2: u32) : (u32, u32) {
        assert!(arg1 > 0, 1);
        assert!(arg2 > 0, 2);
        let v0 = (arg1 as u64);
        let v1 = bias_for(v0);
        let v2 = shift(arg0, v1);
        let v3 = v2 - v2 % v0 - ((arg2 as u64) - 1) / 2 * v0;
        (unshift(v3, v1), unshift(v3 + (arg2 as u64) * v0, v1))
    }

    public fun assert_outside(arg0: u32, arg1: u32, arg2: u32) {
        assert!(!contains(arg0, arg1, arg2), 3);
    }

    public fun assert_price_within(arg0: u128, arg1: u128, arg2: u128) {
        assert!(arg1 <= arg0 && arg0 <= arg2, 4);
    }

    fun bias_for(arg0: u64) : u64 {
        (2147483648 + arg0 - 1) / arg0 * arg0
    }

    public fun contains(arg0: u32, arg1: u32, arg2: u32) : bool {
        let v0 = shift(arg0, 2147483648);
        shift(arg1, 2147483648) <= v0 && v0 < shift(arg2, 2147483648)
    }

    fun shift(arg0: u32, arg1: u64) : u64 {
        let v0 = (arg0 as u64);
        if (v0 >= 2147483648) {
            arg1 - 4294967296 - v0
        } else {
            arg1 + v0
        }
    }

    fun unshift(arg0: u64, arg1: u64) : u32 {
        if (arg0 >= arg1) {
            ((arg0 - arg1) as u32)
        } else {
            ((4294967296 - arg1 - arg0) as u32)
        }
    }

    // decompiled from Move bytecode v7
}

