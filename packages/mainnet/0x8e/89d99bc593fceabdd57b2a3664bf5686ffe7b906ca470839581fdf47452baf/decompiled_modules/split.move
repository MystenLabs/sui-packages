module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::split {
    public(friend) fun can_move(arg0: bool, arg1: u128, arg2: u128) : bool {
        arg0 && arg2 < arg1 || arg2 > arg1
    }

    public(friend) fun reference_a(arg0: u64, arg1: u64, arg2: u128) : u64 {
        if (arg0 > 0) {
            return arg0
        };
        (0x1::u256::min(value_in_a(arg1, arg2), 18446744073709551615) as u64)
    }

    public(friend) fun sale(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u128, arg5: u64, arg6: u64) : (bool, u64) {
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        let v2 = (arg3 as u256);
        let v3 = (arg2 as u256);
        if (v1 * v3 < v0 * v2) {
            (true, (((v0 * v2 - v1 * v3) / (value_in_b_wide(v3, arg4) * ((arg6 - arg5) as u256) / (arg6 as u256) + v2)) as u64))
        } else if (v1 * v3 > v0 * v2) {
            (false, (((v1 * v3 - v0 * v2) / (value_in_a(arg3, arg4) * ((arg6 - arg5) as u256) / (arg6 as u256) + v3)) as u64))
        } else {
            (false, 0)
        }
    }

    public(friend) fun value_in_a(arg0: u64, arg1: u128) : u256 {
        let v0 = (arg1 as u256);
        ((arg0 as u256) << 128) / v0 * v0
    }

    public(friend) fun value_in_b(arg0: u64, arg1: u128) : u256 {
        value_in_b_wide((arg0 as u256), arg1)
    }

    fun value_in_b_wide(arg0: u256, arg1: u128) : u256 {
        let v0 = (arg1 as u256);
        (arg0 * v0 >> 64) * v0 >> 64
    }

    public(friend) fun within_value(arg0: u64, arg1: u64, arg2: u64, arg3: u128) : (u64, u64) {
        let v0 = value_in_b(arg0, arg3) + (arg1 as u256);
        let v1 = (arg2 as u256);
        if (v0 <= v1) {
            return (arg0, arg1)
        };
        ((((arg0 as u256) * v1 / v0) as u64), (((arg1 as u256) * v1 / v0) as u64))
    }

    // decompiled from Move bytecode v7
}

