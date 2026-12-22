module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees {
    public fun creator_portion(arg0: u64) : u64 {
        arg0 - stake_portion(arg0)
    }

    public fun default_mint_price() : u64 {
        5000000000
    }

    public fun default_mood_chip_price() : u64 {
        4000000000
    }

    public fun default_neon_forge_fee() : u64 {
        5000000000
    }

    public fun default_record_mixtape_fee() : u64 {
        2000000000
    }

    public fun dutch_price(arg0: u64, arg1: u8, arg2: u64, arg3: u64) : u64 {
        let (v0, v1, v2) = if (arg1 == 0) {
            (20000, 11000, 86400000)
        } else {
            (100000, 50000, 172800000)
        };
        let v3 = (((arg0 as u128) * v0 / (10000 as u128)) as u64);
        if (arg3 <= arg2) {
            return v3
        };
        let v4 = arg3 - arg2;
        if (v4 >= v2) {
            (((arg0 as u128) * v1 / (10000 as u128)) as u64)
        } else {
            v3 - ((((v3 - (((arg0 as u128) * v1 / (10000 as u128)) as u64)) as u128) * (v4 as u128) / (v2 as u128)) as u64)
        }
    }

    public fun dutch_price_with_floor(arg0: u64, arg1: u64, arg2: u8, arg3: u64, arg4: u64) : u64 {
        let (v0, v1, v2) = if (arg2 == 0) {
            (20000, 11000, 86400000)
        } else {
            (100000, 50000, 172800000)
        };
        let v3 = (10000 as u128);
        let v4 = (arg0 as u128) * v0 / v3;
        let v5 = v4;
        let v6 = (arg1 as u128) * v1 / v3;
        if (v4 < v6) {
            v5 = v6;
        };
        let v7 = if (arg4 <= arg3) {
            v5
        } else {
            let v8 = ((arg4 - arg3) as u128);
            if (v8 >= (v2 as u128)) {
                v6
            } else {
                v5 - (v5 - v6) * v8 / (v2 as u128)
            }
        };
        let v9 = 18446744073709551615;
        if (v7 > v9) {
            (v9 as u64)
        } else {
            (v7 as u64)
        }
    }

    public fun early_epochs() : u64 {
        7
    }

    public fun puzzle_fee_mist(arg0: u64) : u64 {
        let v0 = if (arg0 == 0) {
            1
        } else {
            arg0
        };
        let v1 = if (v0 > 5) {
            5
        } else {
            v0
        };
        v1 * 1000000000
    }

    public fun royalty_bps() : u16 {
        500
    }

    public fun stake_portion(arg0: u64) : u64 {
        (((arg0 as u128) * (9500 as u128) / (10000 as u128)) as u64)
    }

    public fun unwrap_fee_bps(arg0: u64, arg1: u64) : u64 {
        if (arg1 < arg0 + 7) {
            1000
        } else {
            200
        }
    }

    public fun unwrap_split(arg0: u64, arg1: u64, arg2: u64) : (u64, u64) {
        let v0 = (((arg0 as u128) * (unwrap_fee_bps(arg1, arg2) as u128) / (10000 as u128)) as u64);
        (v0, arg0 - v0)
    }

    // decompiled from Move bytecode v7
}

