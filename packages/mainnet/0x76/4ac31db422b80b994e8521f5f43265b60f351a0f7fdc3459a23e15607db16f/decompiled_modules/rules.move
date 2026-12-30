module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules {
    struct Rules has copy, drop, store {
        full_energy: u16,
        match_energy: u16,
        beating_energy: u16,
        refill_ms: u64,
        sessions_a_day: u8,
        session_worth: u16,
        win_worth: u16,
        loss_worth: u16,
        cost_base: u8,
        cost_step: u8,
        reach: u8,
        rival_below: u8,
        same_rival_days: u32,
        same_house_days: u32,
        behind_after: u8,
        behind_step: u8,
        behind_most: u8,
        setback: u16,
        floor: u8,
        level_gap: u16,
        first_bar_days: u32,
        second_bar_days: u32,
        longest_visit: u8,
        deliver_within_ms: u64,
    }

    public fun bar_days(arg0: &Rules, arg1: u8) : u32 {
        if (arg1 == 0) {
            arg0.first_bar_days
        } else if (arg1 == 1) {
            arg0.second_bar_days
        } else {
            forever()
        }
    }

    public fun beating_energy(arg0: &Rules) : u16 {
        arg0.beating_energy
    }

    public fun ceiling(arg0: &Rules, arg1: u8) : u8 {
        let v0 = (arg1 as u64) * (arg0.reach as u64);
        if (v0 > (100 as u64)) {
            100
        } else {
            (v0 as u8)
        }
    }

    public fun cost(arg0: &Rules, arg1: u8) : u32 {
        ((arg0.cost_base as u32) + (arg1 as u32) / (arg0.cost_step as u32)) * 100
    }

    public fun deliver_within_ms(arg0: &Rules) : u64 {
        arg0.deliver_within_ms
    }

    public fun floor(arg0: &Rules) : u8 {
        arg0.floor
    }

    public fun forever() : u32 {
        4000000000
    }

    public fun full_energy(arg0: &Rules) : u16 {
        arg0.full_energy
    }

    public fun help(arg0: &Rules, arg1: u16, arg2: u16) : u32 {
        let v0 = if (arg1 > arg2) {
            (((arg1 - arg2) / (5 as u16)) as u32)
        } else {
            0
        };
        let v1 = (arg0.behind_after as u32);
        if (v0 <= v1) {
            return 100
        };
        100 + 0x1::u32::min((v0 - v1) * (arg0.behind_step as u32), (arg0.behind_most as u32))
    }

    public fun level_gap(arg0: &Rules) : u16 {
        arg0.level_gap
    }

    public fun longest_visit(arg0: &Rules) : u8 {
        arg0.longest_visit
    }

    public fun loss_worth(arg0: &Rules) : u16 {
        arg0.loss_worth
    }

    public fun match_energy(arg0: &Rules) : u16 {
        arg0.match_energy
    }

    public fun new(arg0: u16, arg1: u16, arg2: u16, arg3: u64, arg4: u8, arg5: u16, arg6: u16, arg7: u16, arg8: u8, arg9: u8, arg10: u8, arg11: u8, arg12: u32, arg13: u32, arg14: u8, arg15: u8, arg16: u8, arg17: u16, arg18: u8, arg19: u16, arg20: u32, arg21: u32, arg22: u8, arg23: u64) : Rules {
        assert!(arg4 <= 3, 13906834466401419269);
        let v0 = if (arg1 >= 1) {
            if (arg1 <= arg0) {
                if (arg0 <= 1000) {
                    arg2 <= arg0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13906834470696386565);
        assert!(arg3 * (arg0 as u64) >= 21600000, 13906834474991353861);
        let v1 = if (arg5 <= 1000) {
            if (arg6 <= 1000) {
                arg7 <= 1000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13906834479286321157);
        let v2 = if (arg8 > 0) {
            if (arg9 > 0) {
                arg10 <= 20
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13906834483581288453);
        let v3 = if (arg16 <= 100) {
            if (arg17 <= 1000) {
                arg18 <= 10
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906834487876255749);
        let v4 = if (arg12 >= 1) {
            if (arg13 >= 1) {
                if (arg20 <= 30) {
                    arg21 <= 90
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 13906834492171223045);
        assert!(arg22 >= 1 && arg22 <= 30, 13906834496466190341);
        assert!(arg23 >= 600000 && arg23 <= 172800000, 13906834500761157637);
        Rules{
            full_energy       : arg0,
            match_energy      : arg1,
            beating_energy    : arg2,
            refill_ms         : arg3,
            sessions_a_day    : arg4,
            session_worth     : arg5,
            win_worth         : arg6,
            loss_worth        : arg7,
            cost_base         : arg8,
            cost_step         : arg9,
            reach             : arg10,
            rival_below       : arg11,
            same_rival_days   : arg12,
            same_house_days   : arg13,
            behind_after      : arg14,
            behind_step       : arg15,
            behind_most       : arg16,
            setback           : arg17,
            floor             : arg18,
            level_gap         : arg19,
            first_bar_days    : arg20,
            second_bar_days   : arg21,
            longest_visit     : arg22,
            deliver_within_ms : arg23,
        }
    }

    public fun refill_ms(arg0: &Rules) : u64 {
        arg0.refill_ms
    }

    public fun rival_below(arg0: &Rules) : u8 {
        arg0.rival_below
    }

    public fun same_house_days(arg0: &Rules) : u32 {
        arg0.same_house_days
    }

    public fun same_rival_days(arg0: &Rules) : u32 {
        arg0.same_rival_days
    }

    public fun session_worth(arg0: &Rules) : u16 {
        arg0.session_worth
    }

    public fun sessions_a_day(arg0: &Rules) : u8 {
        arg0.sessions_a_day
    }

    public fun setback(arg0: &Rules) : u16 {
        arg0.setback
    }

    public fun skills() : u64 {
        5
    }

    public fun starting() : Rules {
        new(100, 10, 20, 864000, 1, 100, 60, 30, 10, 2, 20, 10, 7, 1, 5, 4, 100, 60, 10, 5, 7, 30, 7, 7200000)
    }

    public fun top() : u8 {
        100
    }

    public fun win_worth(arg0: &Rules) : u16 {
        arg0.win_worth
    }

    // decompiled from Move bytecode v7
}

