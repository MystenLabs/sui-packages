module 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::book {
    public fun fill(arg0: &vector<u64>, arg1: &vector<u64>, arg2: u64, arg3: bool, arg4: u64, arg5: u64, arg6: u64) : (u64, u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = (arg4 as u256);
        let v4 = 0;
        while (v4 < 0x1::vector::length<u64>(arg0)) {
            let v5 = (*0x1::vector::borrow<u64>(arg0, v4) as u256);
            let v6 = if (arg3) {
                v3
            } else {
                v3 * 1000000000 / v5
            };
            let v7 = 0x1::u256::min(v6, (*0x1::vector::borrow<u64>(arg1, v4) as u256));
            let v8 = v7 - v7 % (arg5 as u256);
            let v9 = v8 * v5 / 1000000000;
            v2 = v2 + v8;
            v1 = v1 + v9;
            v0 = v0 + v8 * 0x1::u256::diff(v5, (arg2 as u256)) / 1000000000;
            let v10 = if (arg3) {
                v8
            } else {
                v9
            };
            v3 = v3 - v10;
            v4 = v4 + 1;
        };
        if (v2 < (arg6 as u256)) {
            (0, 0, 0)
        } else {
            ((v2 as u64), (v1 as u64), (v0 as u64))
        }
    }

    public fun price(arg0: u128, arg1: bool) : u64 {
        let v0 = if (arg1) {
            0x1::u256::divide_and_round_up((arg0 as u256) * (arg0 as u256) * 1000000000, 340282366920938463463374607431768211456)
        } else {
            (arg0 as u256) * (arg0 as u256) * 1000000000 / 340282366920938463463374607431768211456
        };
        (0x1::u256::min(0x1::u256::max(v0, 1), 9223372036854775807) as u64)
    }

    // decompiled from Move bytecode v7
}

