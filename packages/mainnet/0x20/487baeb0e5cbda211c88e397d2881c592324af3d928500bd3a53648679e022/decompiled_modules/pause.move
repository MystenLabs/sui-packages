module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause {
    public fun swap() : u64 {
        1
    }

    public fun add_liquidity() : u64 {
        2
    }

    public fun all() : u64 {
        31
    }

    public(friend) fun assert_allowed(arg0: u64, arg1: u64, arg2: u64) {
        if (!is_paused(arg0, arg1, arg2)) {
            return
        } else if (arg2 == 1) {
            abort 13835058514843664385
        } else if (arg2 == 2) {
            abort 13835339994115473411
        } else if (arg2 == 4) {
            abort 13835621473387282437
        } else {
            assert!(arg2 == 8, 13836184431930900489);
            abort 13835902952659091463
        };
    }

    fun assert_valid(arg0: u64) {
        assert!(arg0 != 0 && arg0 & 31 == arg0, 13836466009986957323);
    }

    public(friend) fun clear(arg0: u64, arg1: u64) : u64 {
        assert_valid(arg1);
        arg0 ^ arg0 & arg1
    }

    public fun collect_fee() : u64 {
        8
    }

    public fun collect_reward() : u64 {
        16
    }

    public fun fees_held(arg0: u64, arg1: u64) : bool {
        is_paused(arg0, arg1, 8)
    }

    public fun is_paused(arg0: u64, arg1: u64, arg2: u64) : bool {
        (arg0 | arg1) & arg2 != 0
    }

    public fun protocol_fee_collection() : u64 {
        8
    }

    public fun remove_liquidity() : u64 {
        4
    }

    public(friend) fun set(arg0: u64, arg1: u64) : u64 {
        assert_valid(arg1);
        arg0 | arg1
    }

    // decompiled from Move bytecode v7
}

