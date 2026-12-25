module 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote {
    struct Quote has copy, drop {
        a2b: bool,
        gain: u64,
    }

    public fun quote(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u64, arg5: u64) : 0x1::option::Option<Quote> {
        if (arg1 == 0) {
            return 0x1::option::none<Quote>()
        };
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        if (arg0 > arg2) {
            let v3 = (arg2 as u256);
            let v4 = 0x1::u256::min(v1 * 18446744073709551616 * (v0 - v3) / v0 * v3, (arg4 as u256));
            gained(true, v1 * (v0 - v1 * 18446744073709551616 * v0 / (v1 * 18446744073709551616 + v4 * v0)) / 18446744073709551616, v4 * v3 * v3 / 340282366920938463463374607431768211456)
        } else if (arg0 < arg3) {
            let v5 = (arg3 as u256);
            let v6 = 0x1::u256::min(v1 * (v5 - v0) / 18446744073709551616, (arg5 as u256));
            let v7 = v0 + v6 * 18446744073709551616 / v1;
            gained(false, v1 * 18446744073709551616 * (v7 - v0) / v0 * v7 * v5 * v5 / 340282366920938463463374607431768211456, v6)
        } else {
            0x1::option::none<Quote>()
        }
    }

    public fun a2b(arg0: &Quote) : bool {
        arg0.a2b
    }

    public fun gain(arg0: &Quote) : u64 {
        arg0.gain
    }

    fun gained(arg0: bool, arg1: u256, arg2: u256) : 0x1::option::Option<Quote> {
        if (arg1 <= arg2) {
            return 0x1::option::none<Quote>()
        };
        let v0 = Quote{
            a2b  : arg0,
            gain : (0x1::u256::min(arg1 - arg2, 18446744073709551615) as u64),
        };
        0x1::option::some<Quote>(v0)
    }

    // decompiled from Move bytecode v7
}

