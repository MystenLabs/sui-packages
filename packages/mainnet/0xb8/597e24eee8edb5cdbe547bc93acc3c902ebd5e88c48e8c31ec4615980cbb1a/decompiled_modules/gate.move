module 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate {
    struct Gate has drop {
        product: u256,
        exp_biased: u64,
        gate_extra_ppm: u64,
        hops: u64,
        alive: bool,
    }

    public fun add_clmm(arg0: &mut Gate, arg1: u128, arg2: u64, arg3: bool) {
        arg0.hops = arg0.hops + 1;
        let v0 = if (!arg0.alive) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            (arg2 as u256) >= 1000000
        };
        if (v0) {
            arg0.alive = false;
            return
        };
        let v1 = (arg1 as u256);
        let v2 = v1 * v1;
        let v3 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::msb(v2);
        let v4 = if (v3 > 127) {
            v2 >> ((v3 - 127) as u8)
        } else {
            v2 << ((127 - v3) as u8)
        };
        if (arg3) {
            let v5 = arg0.product * v4;
            let v6 = if (v5 & 340282366920938463463374607431768211455 != 0) {
                1
            } else {
                0
            };
            arg0.product = (v5 >> 128) + v6;
            if (v3 >= 127) {
                arg0.exp_biased = arg0.exp_biased + ((v3 - 127) as u64);
            } else {
                arg0.exp_biased = arg0.exp_biased - ((127 - v3) as u64);
            };
        } else {
            let v7 = if (28948022309329048855892746252171976963317496166410141009864396001978282409984 % v4 != 0) {
                1
            } else {
                0
            };
            let v8 = arg0.product * (28948022309329048855892746252171976963317496166410141009864396001978282409984 / v4 + v7);
            let v9 = if (v8 & 170141183460469231731687303715884105727 != 0) {
                1
            } else {
                0
            };
            arg0.product = (v8 >> 127) + v9;
            if (128 >= v3) {
                arg0.exp_biased = arg0.exp_biased + ((128 - v3) as u64);
            } else {
                arg0.exp_biased = arg0.exp_biased - ((v3 - 128) as u64);
            };
        };
        normalize(arg0);
        apply_fee_ppm(arg0, arg2);
    }

    public fun add_ratio(arg0: &mut Gate, arg1: u256, arg2: u256, arg3: u64) {
        arg0.hops = arg0.hops + 1;
        let v0 = if (!arg0.alive) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000
        };
        if (v0) {
            arg0.alive = false;
            return
        };
        let v1 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::msb(arg1);
        let v2 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::msb(arg2);
        let v3 = if (v1 > 127) {
            arg1 >> ((v1 - 127) as u8)
        } else {
            arg1 << ((127 - v1) as u8)
        };
        let v4 = if (v2 > 127) {
            arg2 >> ((v2 - 127) as u8)
        } else {
            arg2 << ((127 - v2) as u8)
        };
        let v5 = v4 << 126;
        let v6 = if (v5 % v3 != 0) {
            1
        } else {
            0
        };
        let v7 = arg0.product * (v5 / v3 + v6);
        let v8 = if (v7 & 85070591730234615865843651857942052863 != 0) {
            1
        } else {
            0
        };
        arg0.product = (v7 >> 126) + v8;
        if (v2 >= v1) {
            arg0.exp_biased = arg0.exp_biased + ((v2 - v1) as u64);
        } else {
            arg0.exp_biased = arg0.exp_biased - ((v1 - v2) as u64);
        };
        normalize(arg0);
        apply_fee_ppm(arg0, arg3);
    }

    public fun add_u64_ratio(arg0: &mut Gate, arg1: u64, arg2: u64, arg3: u64) {
        add_ratio(arg0, (arg1 as u256), (arg2 as u256), arg3);
    }

    fun apply_fee_ppm(arg0: &mut Gate, arg1: u64) {
        if ((arg1 as u256) >= 1000000) {
            arg0.alive = false;
            return
        };
        if (arg1 > 0) {
            arg0.product = arg0.product * (1000000 - (arg1 as u256)) / 1000000;
            normalize(arg0);
        };
    }

    public fun check(arg0: Gate) {
        assert!(passes(&arg0), 501);
    }

    public fun hop_count(arg0: &Gate) : u64 {
        arg0.hops
    }

    public fun is_alive(arg0: &Gate) : bool {
        arg0.alive
    }

    public fun mark_dead(arg0: &mut Gate) {
        arg0.alive = false;
    }

    public fun new(arg0: u64) : Gate {
        Gate{
            product        : 170141183460469231731687303715884105728,
            exp_biased     : 1000000 - 127,
            gate_extra_ppm : arg0,
            hops           : 0,
            alive          : true,
        }
    }

    fun normalize(arg0: &mut Gate) {
        if (arg0.product == 0) {
            arg0.alive = false;
            return
        };
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::msb(arg0.product);
        if (v0 > 127) {
            let v1 = ((v0 - 127) as u8);
            arg0.product = arg0.product >> v1;
            arg0.exp_biased = arg0.exp_biased + (v1 as u64);
        } else if (v0 < 127) {
            let v2 = ((127 - v0) as u8);
            arg0.product = arg0.product << v2;
            arg0.exp_biased = arg0.exp_biased - (v2 as u64);
        };
    }

    public fun passes(arg0: &Gate) : bool {
        let v0 = if (!arg0.alive) {
            true
        } else if (arg0.hops == 0) {
            true
        } else {
            arg0.product == 0
        };
        if (v0) {
            return false
        };
        if (arg0.exp_biased >= 1000000) {
            let v2 = arg0.exp_biased - 1000000;
            v2 >= 96 || arg0.product * 1000000000 << (v2 as u8) >= (1000000 + (arg0.gate_extra_ppm as u256)) * 1000
        } else {
            let v3 = 1000000 - arg0.exp_biased;
            v3 >= 256 && false || arg0.product * 1000000000 >> (v3 as u8) >= (1000000 + (arg0.gate_extra_ppm as u256)) * 1000
        }
    }

    public fun u32_to_u64(arg0: u32) : u64 {
        (arg0 as u64)
    }

    // decompiled from Move bytecode v6
}

