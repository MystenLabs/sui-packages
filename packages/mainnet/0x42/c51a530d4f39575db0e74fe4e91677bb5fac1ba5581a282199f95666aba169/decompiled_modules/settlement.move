module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement {
    public fun fee_amount(arg0: u64, arg1: u64) : u64 {
        assert!(arg1 <= 50, 13835058149771640836);
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    public fun max_fee_bps() : u64 {
        50
    }

    public fun min_net_floor(arg0: u64, arg1: u64) : u64 {
        assert!(arg1 <= 10000, 13835339702057893894);
        ((((arg0 as u128) * ((10000 - arg1) as u128) + (10000 as u128) - 1) / (10000 as u128)) as u64)
    }

    public fun refund_within_limit(arg0: u64, arg1: u64) : bool {
        arg1 < arg0 && (arg1 as u128) * (10000 as u128) <= (arg0 as u128) * (5 as u128)
    }

    public fun split(arg0: u64, arg1: u64, arg2: u64) : (u64, u64, u64) {
        let v0 = fee_amount(arg0, arg1);
        let v1 = arg0 - v0;
        let (v2, v3) = if (v1 > arg2) {
            (v1 - arg2, arg2)
        } else {
            (0, v1)
        };
        (v0, v2, v3)
    }

    // decompiled from Move bytecode v7
}

