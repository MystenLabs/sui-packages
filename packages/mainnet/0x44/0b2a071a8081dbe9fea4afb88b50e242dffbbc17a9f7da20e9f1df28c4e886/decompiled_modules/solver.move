module 0x440b2a071a8081dbe9fea4afb88b50e242dffbbc17a9f7da20e9f1df28c4e886::solver {
    public fun enforce_min_profit_and_into_coin<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::balance::value<T0>(&arg0) >= arg1, 1006);
        0x2::coin::from_balance<T0>(arg0, arg2)
    }

    public fun norm_sqrt_q64(arg0: u128, arg1: bool) : u256 {
        assert!(arg0 > 0, 1002);
        if (!arg1) {
            (arg0 as u256)
        } else {
            18446744073709551616 * 18446744073709551616 / (arg0 as u256)
        }
    }

    public fun relaxed_sqrt_limit(arg0: u128, arg1: bool) : u128 {
        let v0 = if (arg0 / 10 > 0) {
            arg0 / 10
        } else {
            1
        };
        if (arg1) {
            let v2 = if (arg0 > 79226673515401279992447579054 - v0) {
                79226673515401279992447579054
            } else {
                arg0 + v0
            };
            if (v2 < 4295048017) {
                4295048017
            } else {
                v2
            }
        } else {
            let v3 = if (arg0 <= 4295048017 + v0) {
                4295048017
            } else {
                arg0 - v0
            };
            if (v3 > 79226673515401279992447579054) {
                79226673515401279992447579054
            } else {
                v3
            }
        }
    }

    public fun solve_clmm_buy_a_sell_b(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u64) : u64 {
        assert!(arg1 > 0 && arg5 > 0, 1001);
        assert!(arg9 >= arg8 && arg9 > 0, 1005);
        let v0 = norm_sqrt_q64(arg0, arg3);
        let v1 = norm_sqrt_q64(arg4, arg7);
        assert!(v0 > 0 && v1 > 0, 1002);
        assert!(v1 > v0, 1003);
        let v2 = 1000000 - (arg2 as u256);
        let v3 = v1 * 1000000000000000000 / v0;
        let v4 = v3 * v3 / 1000000000000000000 * v2 / 1000000 * (1000000 - (arg6 as u256)) / 1000000;
        assert!(v4 > 1000000000000000000, 1003);
        let v5 = v2 * 1000000000000000000000000000 / 1000000;
        let v6 = (arg1 as u256) * v0;
        assert!(v6 > 0, 1001);
        let v7 = (arg5 as u256) * v0;
        assert!(v7 > 0, 1001);
        let v8 = v5 * 18446744073709551616 / v6 + v5 * 18446744073709551616 / v7 * v3 / 1000000000000000000;
        assert!(v8 > 0, 1003);
        let v9 = sqrt_u256(v4 * 1000000000000000000);
        assert!(v9 > 1000000000000000000, 1003);
        let v10 = (v9 - 1000000000000000000) * 1000000000 / v8 * 90 / 100;
        let v11 = v10;
        let v12 = (arg9 as u256);
        if (v10 > v12) {
            v11 = v12;
        };
        assert!(v11 >= (arg8 as u256), 1004);
        let v13 = v11 * v4 / (1000000000000000000 + v8 * v11 / 1000000000);
        assert!(v13 > v11, 1004);
        assert!(v13 - v11 >= (arg10 as u256), 1004);
        (v11 as u64)
    }

    public fun sqrt_u256(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = 0;
        let v1 = arg0;
        while (v1 >= 340282366920938463463374607431768211456) {
            v1 = v1 >> 128;
            v0 = v0 + 64;
        };
        if (v1 >= 18446744073709551616) {
            v1 = v1 >> 64;
            v0 = v0 + 32;
        };
        if (v1 >= 4294967296) {
            v1 = v1 >> 32;
            v0 = v0 + 16;
        };
        if (v1 >= 65536) {
            v1 = v1 >> 16;
            v0 = v0 + 8;
        };
        if (v1 >= 256) {
            v1 = v1 >> 8;
            v0 = v0 + 4;
        };
        if (v1 >= 16) {
            v1 = v1 >> 4;
            v0 = v0 + 2;
        };
        if (v1 >= 4) {
            v0 = v0 + 1;
        };
        let v2 = 1 << v0 + 1;
        let v3 = v2 + arg0 / v2 >> 1;
        while (v3 < v2) {
            let v4 = v3 + arg0 / v3;
            v3 = v4 >> 1;
        };
        v2
    }

    // decompiled from Move bytecode v7
}

