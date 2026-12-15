module 0x65444244107c345400c4584f5533e5af57c3b0f099c7d1d8c9f4618b3e9bf5e9::math {
    public fun div_up_u128(arg0: u128, arg1: u128) : u128 {
        assert!(arg1 != 0, 0);
        (arg0 + arg1 - 1) / arg1
    }

    public fun liquidity_a_in(arg0: u128, arg1: u128, arg2: u128) : u64 {
        if (arg2 >= arg1 || arg2 == 0) {
            return 0
        };
        let v0 = ((arg0 as u256) << 64) * ((arg1 - arg2) as u256) / (arg1 as u256) * (arg2 as u256);
        if (v0 > (18446744073709551615 as u256)) {
            (18446744073709551615 as u64)
        } else {
            (v0 as u64)
        }
    }

    public fun liquidity_b_in(arg0: u128, arg1: u128, arg2: u128) : u64 {
        if (arg2 <= arg1) {
            return 0
        };
        let v0 = (arg0 as u256) * ((arg2 - arg1) as u256) >> 64;
        if (v0 > (18446744073709551615 as u256)) {
            (18446744073709551615 as u64)
        } else {
            (v0 as u64)
        }
    }

    public fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg2 != 0, 0);
        let v0 = (arg0 as u128) * (arg1 as u128) / (arg2 as u128);
        assert!(v0 <= 18446744073709551615, 1);
        (v0 as u64)
    }

    public fun mul_div_up(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg2 != 0, 0);
        let v0 = (arg2 as u128);
        let v1 = ((arg0 as u128) * (arg1 as u128) + v0 - 1) / v0;
        assert!(v1 <= 18446744073709551615, 1);
        (v1 as u64)
    }

    public fun sqrt_price_x64(arg0: u64, arg1: u64) : u128 {
        assert!(arg0 != 0, 0);
        let v0 = sqrt_u256(((arg1 as u256) << 128) / (arg0 as u256));
        assert!(v0 <= 340282366920938463463374607431768211455, 1);
        (v0 as u128)
    }

    public fun sqrt_u256(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
        let v0 = arg0 / 2 + 1;
        while (v0 < arg0) {
            let v1 = arg0 / v0 + v0;
            v0 = v1 / 2;
        };
        arg0
    }

    public fun to_u64(arg0: u128) : u64 {
        assert!(arg0 <= 18446744073709551615, 1);
        (arg0 as u64)
    }

    // decompiled from Move bytecode v7
}

