module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128 {
    struct I128 has copy, drop, store {
        value: u128,
        sign: bool,
    }

    public fun abs(arg0: I128) : u128 {
        arg0.value
    }

    public fun add(arg0: I128, arg1: I128) : I128 {
        let (v0, v1) = if (arg0.sign == arg1.sign) {
            (arg0.sign, arg0.value + arg1.value)
        } else if (arg0.value >= arg1.value) {
            (arg0.sign, arg0.value - arg1.value)
        } else {
            (arg1.sign, arg1.value - arg0.value)
        };
        from(v1, v0)
    }

    public fun eq(arg0: I128, arg1: I128) : bool {
        arg0.value == arg1.value && arg0.sign == arg1.sign
    }

    public fun from(arg0: u128, arg1: bool) : I128 {
        if (arg0 == 0) {
            I128{value: 0, sign: true}
        } else {
            I128{value: arg0, sign: arg1}
        }
    }

    public fun gt(arg0: I128, arg1: I128) : bool {
        lt(arg1, arg0)
    }

    public fun gte(arg0: I128, arg1: I128) : bool {
        !lt(arg0, arg1)
    }

    public fun is_negative(arg0: I128) : bool {
        !arg0.sign
    }

    public fun is_zero(arg0: I128) : bool {
        arg0.value == 0
    }

    public fun lt(arg0: I128, arg1: I128) : bool {
        arg0.sign && arg1.sign && arg0.value < arg1.value || !arg0.sign && !arg1.sign && arg0.value > arg1.value || !arg0.sign
    }

    public fun lte(arg0: I128, arg1: I128) : bool {
        !gt(arg0, arg1)
    }

    public fun neg(arg0: I128) : I128 {
        from(arg0.value, !arg0.sign)
    }

    public fun negative(arg0: u128) : I128 {
        from(arg0, false)
    }

    public fun positive(arg0: u128) : I128 {
        from(arg0, true)
    }

    public fun sign(arg0: I128) : bool {
        arg0.sign
    }

    public fun sub(arg0: I128, arg1: I128) : I128 {
        add(arg0, neg(arg1))
    }

    public fun value(arg0: I128) : u128 {
        arg0.value
    }

    public fun zero() : I128 {
        I128{
            value : 0,
            sign  : true,
        }
    }

    // decompiled from Move bytecode v7
}

