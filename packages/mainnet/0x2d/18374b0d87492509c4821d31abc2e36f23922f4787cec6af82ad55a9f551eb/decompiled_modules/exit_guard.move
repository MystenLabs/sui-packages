module 0x2d18374b0d87492509c4821d31abc2e36f23922f4787cec6af82ad55a9f551eb::exit_guard {
    struct Snapshot {
        base: u256,
        quote: u256,
        maker_after: u256,
        taker_after: u256,
        maker_sells: bool,
    }

    public fun assert_fill(arg0: Snapshot, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: u64, arg6: u64, arg7: u256, arg8: bool, arg9: u256, arg10: bool, arg11: bool) {
        let Snapshot {
            base        : v0,
            quote       : v1,
            maker_after : v2,
            taker_after : v3,
            maker_sells : v4,
        } = arg0;
        let v5 = if (arg1 == v0) {
            if (arg2 == v1) {
                if (arg3 == 0) {
                    arg4 == 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 4);
        assert!(arg5 == 0 && arg6 == 0, 2);
        assert!(arg7 == v2 && arg9 == v3, 5);
        assert!(v2 == 0 || arg8 != v4, 5);
        assert!(v3 == 0 || arg10 == v4, 5);
        assert!(arg11, 1);
    }

    fun remainder(arg0: u256, arg1: u256) : u256 {
        assert!(arg0 >= arg1, 5);
        arg0 - arg1
    }

    public fun snapshot(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: bool, arg5: u64, arg6: u64, arg7: u256, arg8: bool, arg9: u256, arg10: bool, arg11: u256, arg12: u256, arg13: bool) : Snapshot {
        let v0 = if (arg1 == arg0) {
            if (arg2 == arg3) {
                arg4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        assert!(arg5 == 1 && arg6 == 0, 2);
        assert!(arg11 > 0 && arg12 > 0, 4);
        assert!(arg8 != arg13 && arg10 == arg13, 5);
        Snapshot{
            base        : arg11,
            quote       : arg12,
            maker_after : remainder(arg7, arg11),
            taker_after : remainder(arg9, arg11),
            maker_sells : arg13,
        }
    }

    // decompiled from Move bytecode v7
}

