module 0x7a2703ccc1c652b59ed40e4402a787f326174b712196ae028af590b40cbb300d::entry_guard {
    struct Snapshot {
        base: u256,
        quote: u256,
        maker_sells: bool,
    }

    public fun assert_fill(arg0: Snapshot, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: u64, arg6: u64, arg7: u256, arg8: bool, arg9: u256, arg10: bool, arg11: bool) {
        let Snapshot {
            base        : v0,
            quote       : v1,
            maker_sells : v2,
        } = arg0;
        let v3 = if (arg1 == v0) {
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
        assert!(v3, 4);
        assert!(arg5 == 0 && arg6 == 0, 2);
        assert!(arg7 == v0 && arg9 == v0, 5);
        assert!(arg8 == v2 && arg10 != v2, 5);
        assert!(arg11, 1);
    }

    public fun snapshot(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: bool, arg5: u64, arg6: u64, arg7: u256, arg8: u256, arg9: bool, arg10: bool, arg11: u256, arg12: u256, arg13: bool) : Snapshot {
        let v0 = if (arg1 == arg0) {
            if (arg2 == arg3) {
                !arg4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        assert!(arg5 == 1 && arg6 == 0, 2);
        let v1 = if (arg7 == 0) {
            if (arg8 == 0) {
                arg9 == arg10
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        assert!(arg11 > 0 && arg12 > 0, 4);
        Snapshot{
            base        : arg11,
            quote       : arg12,
            maker_sells : arg13,
        }
    }

    // decompiled from Move bytecode v7
}

