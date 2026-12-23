module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math {
    public fun bps() : u64 {
        10000
    }

    public fun bps_of(arg0: u64, arg1: u64) : u64 {
        mul_div(arg0, arg1, 10000)
    }

    public fun ceiling_key(arg0: u64, arg1: u64) : u16 {
        let v0 = if (arg0 < 1) {
            0
        } else if (arg0 < 2) {
            1
        } else if (arg0 < 4) {
            2
        } else if (arg0 < 8) {
            3
        } else if (arg0 < 16) {
            4
        } else {
            5
        };
        let v1 = arg1 / 1000;
        let v2 = if (v1 < 10) {
            v1
        } else {
            10 + (v1 - 10) / 5
        };
        let v3 = if (v2 > 99) {
            99
        } else {
            v2
        };
        ((v0 * 100 + v3) as u16)
    }

    public fun clamp_limit_bps() : u64 {
        1250000
    }

    public fun edge_paid(arg0: u64, arg1: u64) : u64 {
        mul_div(arg0, arg1, 1000000)
    }

    public fun fill_mult_raw(arg0: u64, arg1: u64) : u64 {
        if (arg0 == 0 || arg1 >= 1000000) {
            return 0
        };
        let v0 = ((1000000 - arg1) as u128) * (10000 as u128) / 1000 * (arg0 as u128) * 1000;
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    public fun fill_rule() : u64 {
        2
    }

    public fun max(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun max_edge_ppm() : u64 {
        80000
    }

    public fun max_mult_bps() : u64 {
        1000000
    }

    public fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun min_edge_ppm() : u64 {
        50000
    }

    public fun min_mult_bps() : u64 {
        11000
    }

    public fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) * (arg1 as u128) / (arg2 as u128);
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    public fun payout(arg0: u64, arg1: u64) : u64 {
        mul_div(arg0, arg1, 10000)
    }

    public fun ppm() : u64 {
        1000000
    }

    public fun protocol_fill(arg0: u64) : (bool, u64, bool) {
        if (arg0 < 11000 || arg0 > 1250000) {
            return (false, 0, false)
        };
        if (arg0 > 1000000) {
            return (true, 1000000, true)
        };
        (true, arg0, false)
    }

    public fun protocol_fill_capped(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (bool, u64, bool) {
        if (arg0 < arg1 || arg0 > arg3) {
            return (false, 0, false)
        };
        if (arg0 > arg2) {
            return (true, arg2, true)
        };
        (true, arg0, false)
    }

    public fun sat_sub(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun within_tolerance(arg0: u64, arg1: u64, arg2: u64) : bool {
        if (arg2 == 18446744073709551615) {
            return true
        };
        if (arg1 == 0) {
            return false
        };
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        (v0 as u128) * (10000 as u128) <= (arg2 as u128) * (arg1 as u128)
    }

    // decompiled from Move bytecode v7
}

