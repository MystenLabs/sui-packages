module 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math {
    public fun best_a_in(arg0: u128, arg1: u128, arg2: u64, arg3: u128, arg4: u128, arg5: u64) : u64 {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg4 == 0) {
            true
        } else {
            !has_edge(arg0, arg3, arg2, arg5)
        };
        if (v0) {
            return 0
        };
        let v1 = (arg0 as u256);
        let v2 = (arg1 as u256);
        let v3 = (arg3 as u256);
        let v4 = (arg4 as u256);
        let v5 = 1000000 - (arg2 as u256);
        let v6 = 1000000 - (arg5 as u256);
        let v7 = v2 * v1 / 18446744073709551616;
        let v8 = v4 * v3 / 18446744073709551616;
        let v9 = sqrt(v4 * 18446744073709551616 / v3 * v7) * sqrt(v5 * v6);
        let v10 = sqrt(v2 * 18446744073709551616 / v1 * v8) * 1000000;
        if (v9 <= v10) {
            return 0
        };
        let v11 = v5 * (1000000 * v8 + v6 * v7);
        if (v11 == 0) {
            return 0
        };
        let v12 = v10 * (v9 - v10) / v11;
        if (v12 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v12 as u64)
        }
    }

    public fun edge_ratio(arg0: u128, arg1: u128, arg2: u64, arg3: u64) : u256 {
        let v0 = (arg0 as u256) >> 16;
        let v1 = (arg1 as u256) >> 16;
        v0 * v0 * (1000000 - (arg2 as u256)) * (1000000 - (arg3 as u256)) / v1 * v1 * 1000000
    }

    public fun has_edge(arg0: u128, arg1: u128, arg2: u64, arg3: u64) : bool {
        let v0 = (arg0 as u256) >> 16;
        let v1 = (arg1 as u256) >> 16;
        v0 * v0 * (1000000 - (arg2 as u256)) * (1000000 - (arg3 as u256)) > v1 * v1 * 1000000000000
    }

    public fun joint_fee(arg0: u64, arg1: u64) : u64 {
        ((1000000 - (1000000 - (arg0 as u256)) * (1000000 - (arg1 as u256)) / 1000000) as u64)
    }

    public fun joint_liquidity(arg0: u128, arg1: u128) : u128 {
        let v0 = ((arg0 as u256) << 64) / (arg1 as u256);
        if (v0 >> 100 > 0) {
            1267650600228229401496703205376
        } else {
            (v0 as u128)
        }
    }

    public fun joint_price(arg0: u128, arg1: u128) : u128 {
        let v0 = ((arg0 as u256) << 64) / (arg1 as u256);
        if (v0 >> 128 > 0) {
            170141183460469231731687303715884105728
        } else {
            (v0 as u128)
        }
    }

    public fun sqrt(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
        let v0 = 0;
        let v1 = 128;
        while (v1 > 0) {
            if (arg0 >> v1 > 0) {
                arg0 = arg0 >> v1;
                v0 = v0 + v1;
            };
            v1 = v1 / 2;
        };
        let v2 = 1 << v0 / 2 + 1;
        loop {
            let v3 = (v2 + arg0 / v2) / 2;
            if (v3 >= v2) {
                break
            };
            v2 = v3;
        };
        v2
    }

    public fun targets(arg0: u128, arg1: u128, arg2: u64, arg3: u64, arg4: u64) : (u128, u128, u64) {
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        let v2 = 1000000 - (arg2 as u256);
        let v3 = v1 * 18446744073709551616 * v0 / (v1 * 18446744073709551616 + (arg4 as u256) * v2 / 1000000 * v0);
        let v4 = v1 * (v0 - v3) / 18446744073709551616;
        let v5 = if (v4 > 18000000000000000000) {
            0
        } else {
            (v4 as u64)
        };
        ((v3 as u128), ((v3 * sqrt(v2 * (1000000 - (arg3 as u256))) / 1000000) as u128), v5)
    }

    public fun wide_edge(arg0: u128, arg1: u128, arg2: u64, arg3: u64) : bool {
        let v0 = (arg0 as u256) >> 16;
        let v1 = (arg1 as u256) >> 16;
        v0 * v0 * (1000000 - (arg2 as u256)) * (1000000 - (arg3 as u256)) * 1000 > v1 * v1 * 1000000000000 * 1001
    }

    // decompiled from Move bytecode v7
}

