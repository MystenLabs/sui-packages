module 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods {
    public fun check_tz(arg0: u64) {
        assert!(arg0 <= 2 * 840, 100);
    }

    fun days_from_civil(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg1 <= 2) {
            arg0 - 1
        } else {
            arg0
        };
        let v1 = v0 / 400;
        let v2 = v0 - v1 * 400;
        let v3 = if (arg1 > 2) {
            arg1 - 3
        } else {
            arg1 + 9
        };
        v1 * 146097 + v2 * 365 + v2 / 4 - v2 / 100 + (153 * v3 + 2) / 5 + arg2 - 1 - 719468
    }

    public fun is_kind(arg0: u8) : bool {
        arg0 == 0 || arg0 == 1
    }

    public fun last_day_of(arg0: u8, arg1: u64) : u64 {
        assert!(is_kind(arg0), 101);
        if (arg0 == 0) {
            arg1 * 7 + 3
        } else {
            let v1 = arg1 % 12 + 1;
            let (v2, v3) = if (v1 == 12) {
                (arg1 / 12 + 1, 1)
            } else {
                (arg1 / 12, v1 + 1)
            };
            days_from_civil(v2, v3, 1) - 1
        }
    }

    public fun local_day(arg0: u64, arg1: u64) : u64 {
        check_tz(arg1);
        (arg0 + arg1 * 60000 - 840 * 60000) / 86400000
    }

    public fun month() : u8 {
        1
    }

    public fun month_index(arg0: u64) : u64 {
        let v0 = arg0 + 719468;
        let v1 = v0 / 146097;
        let v2 = v0 - v1 * 146097;
        let v3 = (v2 - v2 / 1460 + v2 / 36524 - v2 / 146096) / 365;
        let v4 = (5 * (v2 - 365 * v3 + v3 / 4 - v3 / 100) + 2) / 153;
        let v5 = if (v4 < 10) {
            v4 + 3
        } else {
            v4 - 9
        };
        let v6 = v3 + v1 * 400;
        let v7 = v6;
        if (v5 <= 2) {
            v7 = v6 + 1;
        };
        v7 * 12 + v5 - 1
    }

    public fun period_of(arg0: u8, arg1: u64, arg2: u64) : u64 {
        period_of_day(arg0, local_day(arg1, arg2))
    }

    public fun period_of_day(arg0: u8, arg1: u64) : u64 {
        assert!(is_kind(arg0), 101);
        if (arg0 == 0) {
            week_index(arg1)
        } else {
            month_index(arg1)
        }
    }

    public fun week() : u8 {
        0
    }

    public fun week_index(arg0: u64) : u64 {
        (arg0 + 3) / 7
    }

    // decompiled from Move bytecode v7
}

