module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth {
    struct FeeGrowth has copy, drop, store {
        value: u128,
    }

    public fun add(arg0: FeeGrowth, arg1: FeeGrowth) : FeeGrowth {
        FeeGrowth{value: (((arg0.value as u256) + (arg1.value as u256) & 340282366920938463463374607431768211455) as u128)}
    }

    public fun eq(arg0: FeeGrowth, arg1: FeeGrowth) : bool {
        arg0.value == arg1.value
    }

    public fun fees_owed(arg0: FeeGrowth, arg1: u128) : u64 {
        let v0 = (arg0.value as u256) * (arg1 as u256) / 18446744073709551616;
        assert!(v0 <= 18446744073709551615, 13835340028475408390);
        (v0 as u64)
    }

    public fun from_fee_amount(arg0: u64, arg1: u128) : FeeGrowth {
        assert!(arg1 > 0, 13835058450419351556);
        FeeGrowth{value: (((arg0 as u256) * 18446744073709551616 / (arg1 as u256)) as u128)}
    }

    public fun from_raw(arg0: u128) : FeeGrowth {
        FeeGrowth{value: arg0}
    }

    public fun is_zero(arg0: FeeGrowth) : bool {
        arg0.value == 0
    }

    public fun owed_x64(arg0: FeeGrowth, arg1: u128) : u128 {
        (((arg0.value as u256) * (arg1 as u256)) as u128)
    }

    public fun sub(arg0: FeeGrowth, arg1: FeeGrowth) : FeeGrowth {
        FeeGrowth{value: (((arg0.value as u256) + 340282366920938463463374607431768211456 - (arg1.value as u256) & 340282366920938463463374607431768211455) as u128)}
    }

    public fun value(arg0: FeeGrowth) : u128 {
        arg0.value
    }

    public fun zero() : FeeGrowth {
        FeeGrowth{value: 0}
    }

    // decompiled from Move bytecode v7
}

