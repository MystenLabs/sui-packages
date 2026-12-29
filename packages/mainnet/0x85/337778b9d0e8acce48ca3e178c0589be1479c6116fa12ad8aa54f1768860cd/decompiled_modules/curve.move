module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve {
    struct Curve has copy, drop {
        a: u8,
        b: u8,
        is_book: bool,
        fee: u256,
        taken: u256,
        price: u256,
        liquidity: u256,
        low: u256,
        high: u256,
        bids: vector<u64>,
        bid_sizes: vector<u64>,
        asks: vector<u64>,
        ask_sizes: vector<u64>,
        lot: u64,
        min: u64,
    }

    fun swap(arg0: &Curve, arg1: bool, arg2: u64) : u64 {
        if (arg0.liquidity == 0) {
            return 0
        };
        let v0 = arg0.price;
        let v1 = arg0.liquidity;
        let v2 = if (arg1) {
            let v3 = v1 + (arg2 as u256) * (1000000 - arg0.fee) / 1000000 * v0;
            let v4 = (v1 * v0 + v3 - 1) / v3;
            let v5 = v4;
            if (v4 < arg0.low) {
                v5 = arg0.low;
            };
            v1 * (v0 - v5) >> 128
        } else {
            let v6 = v0 + ((arg2 as u256) * (1000000 - arg0.fee) / 1000000 << 128) / v1;
            let v7 = v6;
            if (arg0.high > 0 && v6 > arg0.high) {
                v7 = arg0.high;
            };
            v1 * (v7 - v0) / v7 / v0
        };
        clamp(v2)
    }

    public fun a(arg0: &Curve) : u8 {
        arg0.a
    }

    public fun b(arg0: &Curve) : u8 {
        arg0.b
    }

    public fun book(arg0: u8, arg1: u8, arg2: u64, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: u64, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>) : Curve {
        let v0 = 0x1::option::is_none<u64>(&arg3);
        let v1 = if (v0) {
            (arg2 as u256) * 5 / 4
        } else {
            (0x1::option::destroy_some<u64>(arg3) as u256)
        };
        let v2 = if (v0) {
            v1
        } else {
            0
        };
        Curve{
            a         : arg0,
            b         : arg1,
            is_book   : true,
            fee       : v1,
            taken     : v2,
            price     : 0,
            liquidity : 0,
            low       : 0,
            high      : 0,
            bids      : arg6,
            bid_sizes : arg7,
            asks      : arg8,
            ask_sizes : arg9,
            lot       : arg4,
            min       : arg5,
        }
    }

    fun buy(arg0: &vector<u64>, arg1: &vector<u64>, arg2: u256) : u256 {
        let v0 = 0;
        let v1 = 0;
        let v2 = arg2 * 1000000000;
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            let v3 = (*0x1::vector::borrow<u64>(arg0, v0) as u256);
            let v4 = (*0x1::vector::borrow<u64>(arg1, v0) as u256);
            let v5 = v3 * v4;
            if (v2 <= v5) {
                return v1 + v2 / v3
            };
            v1 = v1 + v4;
            v2 = v2 - v5;
            v0 = v0 + 1;
        };
        v1
    }

    fun clamp(arg0: u256) : u64 {
        let v0 = if (arg0 > 18446744073709551615) {
            18446744073709551615
        } else {
            arg0
        };
        (v0 as u64)
    }

    public(friend) fun correct(arg0: &mut Curve, arg1: bool, arg2: u64, arg3: u64, arg4: u128, arg5: u64) : bool {
        if (arg3 >= arg2 || arg2 - arg3 <= 2) {
            return false
        };
        let v0 = (arg4 as u256);
        let v1 = arg1 && v0 > arg0.low && v0 < arg0.price || v0 > arg0.price && (arg0.high == 0 || v0 < arg0.high);
        let v2 = if (arg5 >= 3) {
            true
        } else if (!v1) {
            true
        } else {
            arg4 == 0
        };
        if (v2) {
            *arg0 = none(arg0.a, arg0.b);
        } else if (arg1) {
            arg0.low = v0;
        } else {
            arg0.high = v0;
        };
        true
    }

    public fun fill(arg0: &Curve, arg1: bool, arg2: u64) : (u64, u64, u64) {
        if (!arg0.is_book) {
            return (swap(arg0, arg1, arg2), 0, 0)
        };
        if (arg1) {
            let v3 = (((arg2 as u256) * 1000000000 / (1000000000 + arg0.taken)) as u64);
            let v4 = v3 - v3 % arg0.lot;
            if (v4 == 0 || v4 < arg0.min) {
                return (0, arg2, 0)
            };
            let v5 = 0;
            let v6 = 0;
            let v7 = v4;
            while (v7 > 0 && v5 < 0x1::vector::length<u64>(&arg0.bids)) {
                let v8 = 0x1::u64::min(v7, *0x1::vector::borrow<u64>(&arg0.bid_sizes, v5));
                v6 = v6 + (v8 as u256) * (*0x1::vector::borrow<u64>(&arg0.bids, v5) as u256) / 1000000000;
                v7 = v7 - v8;
                v5 = v5 + 1;
            };
            let v9 = ((v4 - v7) as u256);
            (clamp(v6), arg2 - ((v9 + v9 * arg0.taken / 1000000000) as u64), clamp(v6 * (arg0.fee - arg0.taken) / 1000000000))
        } else {
            let v10 = 0;
            let v11 = 0;
            let v12 = 0;
            let v13 = (arg2 as u256);
            while (v10 < 0x1::vector::length<u64>(&arg0.asks)) {
                let v14 = (*0x1::vector::borrow<u64>(&arg0.asks, v10) as u256);
                let v15 = (*0x1::vector::borrow<u64>(&arg0.ask_sizes, v10) as u256);
                let v16 = v13 * 1000000000 / (1000000000 + arg0.taken) * 1000000000 / v14;
                let v17 = v16 >= v15;
                let v18 = if (v17) {
                    v15
                } else {
                    v16 - v16 % (arg0.lot as u256)
                };
                let v19 = v18 * v14 / 1000000000;
                v12 = v12 + v18;
                v11 = v11 + v19;
                let v20 = v13 - v19;
                v13 = v20 - v19 * arg0.taken / 1000000000;
                if (!v17) {
                    break
                };
                v10 = v10 + 1;
            };
            if (v12 == 0 || v12 < (arg0.min as u256)) {
                return (0, arg2, 0)
            };
            let v21 = v11 + v11 * arg0.taken / 1000000000;
            let v22 = if (v21 < (arg2 as u256)) {
                arg2 - (v21 as u64)
            } else {
                0
            };
            (clamp(v12), v22, clamp(v11 * (arg0.fee - arg0.taken) / 1000000000))
        }
    }

    public fun is_book(arg0: &Curve) : bool {
        arg0.is_book
    }

    public fun lot(arg0: &Curve) : u64 {
        arg0.lot
    }

    public fun lot_cost(arg0: &Curve) : u128 {
        (((arg0.lot as u256) * (1000000000 + arg0.taken) / 1000) as u128)
    }

    public fun lot_input(arg0: &Curve, arg1: bool) : u128 {
        if (arg1) {
            return lot_cost(arg0)
        };
        if (0x1::vector::is_empty<u64>(&arg0.asks)) {
            0
        } else {
            (0x1::u256::min((arg0.lot as u256) * (*0x1::vector::borrow<u64>(&arg0.asks, 0) as u256) * (1000000000 + arg0.taken) / 1000000000 / 1000, 340282366920938463463374607431768211455) as u128)
        }
    }

    public fun none(arg0: u8, arg1: u8) : Curve {
        Curve{
            a         : arg0,
            b         : arg1,
            is_book   : false,
            fee       : 0,
            taken     : 0,
            price     : 1,
            liquidity : 0,
            low       : 0,
            high      : 0,
            bids      : vector[],
            bid_sizes : vector[],
            asks      : vector[],
            ask_sizes : vector[],
            lot       : 0,
            min       : 0,
        }
    }

    public fun out(arg0: &Curve, arg1: bool, arg2: u64) : u64 {
        if (!arg0.is_book) {
            return swap(arg0, arg1, arg2)
        };
        let v0 = if (arg1) {
            sell(&arg0.bids, &arg0.bid_sizes, (arg2 as u256) * 1000000000 / (1000000000 + arg0.fee))
        } else {
            buy(&arg0.asks, &arg0.ask_sizes, (arg2 as u256) * 1000000000 / (1000000000 + arg0.fee))
        };
        clamp(v0)
    }

    public fun pool(arg0: u8, arg1: u8, arg2: u128, arg3: u128, arg4: u64, arg5: &vector<u128>) : Curve {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = v1;
        let v4 = v0;
        while (v2 < 0x1::vector::length<u128>(arg5)) {
            let v5 = *0x1::vector::borrow<u128>(arg5, v2);
            if (v5 <= arg2) {
                if (v5 > v0) {
                    v4 = v5;
                };
            } else if (v1 == 0 || v5 < v1) {
                v3 = v5;
            };
            v2 = v2 + 1;
        };
        let v6 = if (v4 == arg2) {
            true
        } else if (arg2 >= 79228162514264337593543950336) {
            true
        } else if (arg3 >= 79228162514264337593543950336) {
            true
        } else {
            (arg4 as u256) >= 1000000
        };
        if (v6) {
            return none(arg0, arg1)
        };
        Curve{
            a         : arg0,
            b         : arg1,
            is_book   : false,
            fee       : (arg4 as u256),
            taken     : 0,
            price     : (arg2 as u256),
            liquidity : (arg3 as u256) << 64,
            low       : (v4 as u256),
            high      : (v3 as u256),
            bids      : vector[],
            bid_sizes : vector[],
            asks      : vector[],
            ask_sizes : vector[],
            lot       : 0,
            min       : 0,
        }
    }

    public fun quoted(arg0: u8, arg1: u8, arg2: u64, arg3: u64, arg4: vector<u64>, arg5: vector<u64>, arg6: vector<u64>, arg7: vector<u64>) : Curve {
        Curve{
            a         : arg0,
            b         : arg1,
            is_book   : true,
            fee       : (arg2 as u256),
            taken     : (arg2 as u256),
            price     : 0,
            liquidity : 0,
            low       : 0,
            high      : 0,
            bids      : arg4,
            bid_sizes : arg5,
            asks      : arg6,
            ask_sizes : arg7,
            lot       : 1,
            min       : arg3,
        }
    }

    public fun reach(arg0: &Curve, arg1: bool) : u64 {
        if (!arg0.is_book) {
            return (18446744073709551615 as u64)
        };
        let v0 = if (arg1) {
            0x1::vector::length<u64>(&arg0.bids)
        } else {
            0x1::vector::length<u64>(&arg0.asks)
        };
        let v1 = 0;
        let v2 = 0;
        while (v1 < v0) {
            let v3 = if (arg1) {
                (*0x1::vector::borrow<u64>(&arg0.bid_sizes, v1) as u256)
            } else {
                (*0x1::vector::borrow<u64>(&arg0.asks, v1) as u256) * (*0x1::vector::borrow<u64>(&arg0.ask_sizes, v1) as u256) / 1000000000 + 2
            };
            v2 = v2 + v3;
            v1 = v1 + 1;
        };
        clamp(v2 + v2 * arg0.taken / 1000000000)
    }

    fun sell(arg0: &vector<u64>, arg1: &vector<u64>, arg2: u256) : u256 {
        let v0 = 0;
        let v1 = 0;
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            let v2 = (*0x1::vector::borrow<u64>(arg1, v0) as u256);
            if (arg2 <= v2) {
                return (v1 + arg2 * (*0x1::vector::borrow<u64>(arg0, v0) as u256)) / 1000000000
            };
            v1 = v1 + v2 * (*0x1::vector::borrow<u64>(arg0, v0) as u256);
            arg2 = arg2 - v2;
            v0 = v0 + 1;
        };
        v1 / 1000000000
    }

    // decompiled from Move bytecode v7
}

