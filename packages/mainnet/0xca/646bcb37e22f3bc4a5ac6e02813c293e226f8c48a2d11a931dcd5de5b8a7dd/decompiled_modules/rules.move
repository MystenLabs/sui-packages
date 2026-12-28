module 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules {
    struct Rules has copy, drop, store {
        rebuy_window_ms: u64,
        calm_buys: u64,
        oversize_pct: u64,
        freeze_ms: u64,
        ai_max_ms: u64,
        exit_delay_ms: u64,
    }

    public fun ai_max_ms(arg0: &Rules) : u64 {
        arg0.ai_max_ms
    }

    public fun calm_buys(arg0: &Rules) : u64 {
        arg0.calm_buys
    }

    public fun default() : Rules {
        new(3600000, 2, 300, 600000, 1800000, 3600000)
    }

    public fun exit_delay_ms(arg0: &Rules) : u64 {
        arg0.exit_delay_ms
    }

    public fun flag_churn() : u8 {
        2
    }

    public fun flag_oversize() : u8 {
        4
    }

    public fun flag_rebuy() : u8 {
        1
    }

    public fun flags(arg0: &Rules, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: &vector<u64>, arg4: u64) : u8 {
        let v0 = 0;
        let v1 = v0;
        let v2 = &arg1;
        if (0x1::option::is_some<u64>(v2) && *0x1::option::borrow<u64>(v2) < arg0.rebuy_window_ms) {
            v1 = v0 | 1;
        };
        if (arg2 >= arg0.calm_buys) {
            v1 = v1 | 2;
        };
        let v3 = 0x1::vector::length<u64>(arg3);
        if (v3 >= 3) {
            let v4 = 0;
            let v5 = 0;
            while (v5 < 0x1::vector::length<u64>(arg3)) {
                v4 = v4 + (*0x1::vector::borrow<u64>(arg3, v5) as u128);
                v5 = v5 + 1;
            };
            if ((arg4 as u128) * 100 * (v3 as u128) > (arg0.oversize_pct as u128) * v4) {
                v1 = v1 | 4;
            };
        };
        v1
    }

    public fun freeze_ms(arg0: &Rules) : u64 {
        arg0.freeze_ms
    }

    public fun is_loosening(arg0: &Rules, arg1: &Rules) : bool {
        if (arg1.rebuy_window_ms < arg0.rebuy_window_ms) {
            true
        } else if (arg1.calm_buys > arg0.calm_buys) {
            true
        } else if (arg1.oversize_pct > arg0.oversize_pct) {
            true
        } else if (arg1.freeze_ms < arg0.freeze_ms) {
            true
        } else if (arg1.ai_max_ms < arg0.ai_max_ms) {
            true
        } else {
            arg1.exit_delay_ms < arg0.exit_delay_ms
        }
    }

    public fun min_freeze_ms() : u64 {
        60000
    }

    public fun new(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : Rules {
        assert!(arg0 <= 86400000, 13906834393387302922);
        assert!(arg1 >= 1 && arg1 <= 10, 13906834397682270218);
        assert!(arg2 >= 100 && arg2 <= 10000, 13906834401977237514);
        assert!(arg3 >= 60000 && arg3 <= 3600000, 13906834406272204810);
        assert!(arg4 <= 1800000, 13906834410567172106);
        assert!(arg5 <= 86400000, 13906834414862139402);
        Rules{
            rebuy_window_ms : arg0,
            calm_buys       : arg1,
            oversize_pct    : arg2,
            freeze_ms       : arg3,
            ai_max_ms       : arg4,
            exit_delay_ms   : arg5,
        }
    }

    public fun oversize_pct(arg0: &Rules) : u64 {
        arg0.oversize_pct
    }

    public fun rebuy_window_ms(arg0: &Rules) : u64 {
        arg0.rebuy_window_ms
    }

    public fun ring() : u64 {
        10
    }

    // decompiled from Move bytecode v7
}

