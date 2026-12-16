module 0x5bf9e01f039cdab6dfc59a0bc387bd2068aeb529e469365eb39f075269cd8042::expert {
    struct I has copy, drop, store {
        neg: bool,
        mag: u128,
    }

    struct Ran has copy, drop {
        hour: u64,
        up: bool,
        conf: u8,
        y_neg: bool,
        y_abs: u128,
    }

    fun add(arg0: I, arg1: I) : I {
        if (arg0.neg == arg1.neg) {
            mk(arg0.neg, arg0.mag + arg1.mag)
        } else if (arg0.mag >= arg1.mag) {
            mk(arg0.neg, arg0.mag - arg1.mag)
        } else {
            mk(arg1.neg, arg1.mag - arg0.mag)
        }
    }

    fun bps(arg0: I, arg1: I) : I {
        tdiv(mul(sub(arg0, arg1), pos(10000)), arg1)
    }

    fun clip(arg0: I) : I {
        if (arg0.mag > 3000) {
            mk(arg0.neg, 3000)
        } else {
            arg0
        }
    }

    fun gt0(arg0: &I) : bool {
        !arg0.neg && arg0.mag > 0
    }

    fun lit(arg0: bool, arg1: u128) : I {
        mk(arg0, arg1)
    }

    fun mk(arg0: bool, arg1: u128) : I {
        if (arg1 == 0) {
            I{neg: false, mag: 0}
        } else {
            I{neg: arg0, mag: arg1}
        }
    }

    fun mul(arg0: I, arg1: I) : I {
        mk(arg0.neg != arg1.neg, arg0.mag * arg1.mag)
    }

    fun p(arg0: &vector<u64>, arg1: u64) : I {
        pos((*0x1::vector::borrow<u64>(arg0, 0x1::vector::length<u64>(arg0) - 1 - arg1) as u128))
    }

    fun pos(arg0: u128) : I {
        I{
            neg : false,
            mag : arg0,
        }
    }

    public fun predict(arg0: &vector<u64>) : (bool, u8, bool, u128) {
        let v0 = 0x1::vector::length<u64>(arg0);
        assert!(v0 >= 49, 1);
        let v1 = v0 - 49;
        while (v1 < v0) {
            assert!(*0x1::vector::borrow<u64>(arg0, v1) != 0, 1);
            v1 = v1 + 1;
        };
        let v2 = clip(bps(p(arg0, 23), p(arg0, 24)));
        let v3 = clip(bps(p(arg0, 47), p(arg0, 48)));
        let v4 = clip(bps(p(arg0, 0), p(arg0, 1)));
        let v5 = clip(bps(p(arg0, 0), p(arg0, 24)));
        let v6 = clip(bps(p(arg0, 0), p(arg0, 48)));
        let v7 = add(add(add(add(add(lit(false, 2177), mul(lit(true, 16), v2)), mul(lit(false, 6), v3)), mul(lit(true, 17), v4)), mul(lit(false, 17), v5)), mul(lit(false, 13), v6));
        let v8 = if (gt0(&v7)) {
            pos(v7.mag >> 6)
        } else {
            pos(0)
        };
        let v9 = add(add(add(add(add(lit(true, 5869), mul(lit(false, 14), v2)), mul(lit(false, 15), v3)), mul(lit(false, 10), v4)), mul(lit(false, 53), v5)), mul(lit(false, 7), v6));
        let v10 = if (gt0(&v9)) {
            pos(v9.mag >> 6)
        } else {
            pos(0)
        };
        let v11 = add(add(add(add(add(lit(false, 3752), mul(lit(false, 1), v2)), mul(lit(true, 3), v3)), mul(lit(true, 14), v4)), mul(lit(false, 44), v5)), mul(lit(false, 11), v6));
        let v12 = if (gt0(&v11)) {
            pos(v11.mag >> 6)
        } else {
            pos(0)
        };
        let v13 = add(add(add(add(add(lit(false, 5104), mul(lit(true, 27), v2)), mul(lit(true, 20), v3)), mul(lit(true, 127), v4)), mul(lit(true, 2), v5)), mul(lit(false, 2), v6));
        let v14 = if (gt0(&v13)) {
            pos(v13.mag >> 6)
        } else {
            pos(0)
        };
        let v15 = add(add(add(add(add(lit(true, 5761), mul(lit(true, 23), v2)), mul(lit(false, 10), v3)), mul(lit(true, 84), v4)), mul(lit(true, 7), v5)), mul(lit(false, 8), v6));
        let v16 = if (gt0(&v15)) {
            pos(v15.mag >> 6)
        } else {
            pos(0)
        };
        let v17 = add(add(add(add(add(lit(false, 225), mul(lit(false, 1), v2)), mul(lit(true, 3), v3)), mul(lit(false, 3), v4)), mul(lit(true, 3), v5)), mul(lit(true, 2), v6));
        let v18 = if (gt0(&v17)) {
            pos(v17.mag >> 6)
        } else {
            pos(0)
        };
        let v19 = add(add(add(add(add(lit(true, 2185), mul(lit(false, 14), v2)), mul(lit(true, 14), v3)), mul(lit(false, 13), v4)), mul(lit(true, 14), v5)), mul(lit(true, 18), v6));
        let v20 = if (gt0(&v19)) {
            pos(v19.mag >> 6)
        } else {
            pos(0)
        };
        let v21 = add(add(add(add(add(lit(true, 2040), mul(lit(true, 11), v2)), mul(lit(true, 34), v3)), mul(lit(true, 76), v4)), mul(lit(true, 4), v5)), mul(lit(true, 8), v6));
        let v22 = if (gt0(&v21)) {
            pos(v21.mag >> 6)
        } else {
            pos(0)
        };
        let v23 = add(add(add(add(add(add(add(add(lit(true, 6109), mul(lit(false, 32), v8)), mul(lit(false, 47), v10)), mul(lit(true, 63), v12)), mul(lit(false, 127), v14)), mul(lit(true, 98), v16)), mul(lit(false, 3), v18)), mul(lit(false, 23), v20)), mul(lit(true, 92), v22));
        let v24 = v23.mag * 89 >> 16;
        let v25 = if (v24 > 100) {
            100
        } else {
            v24
        };
        (!v23.neg, (v25 as u8), v23.neg, v23.mag)
    }

    entry fun run(arg0: u64, arg1: vector<u64>) {
        let (v0, v1, v2, v3) = predict(&arg1);
        let v4 = Ran{
            hour  : arg0,
            up    : v0,
            conf  : v1,
            y_neg : v2,
            y_abs : v3,
        };
        0x2::event::emit<Ran>(v4);
    }

    fun sub(arg0: I, arg1: I) : I {
        add(arg0, mk(!arg1.neg, arg1.mag))
    }

    fun tdiv(arg0: I, arg1: I) : I {
        mk(arg0.neg != arg1.neg, arg0.mag / arg1.mag)
    }

    // decompiled from Move bytecode v7
}

