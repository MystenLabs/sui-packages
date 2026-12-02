module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::ladder {
    struct Grid has drop {
        candidates: vector<Candidate>,
    }

    struct Candidate has drop {
        input: u64,
        output: u64,
        cost: u128,
    }

    fun add_deep_cost(arg0: &mut Candidate, arg1: u64, arg2: u64) {
        arg0.cost = 0x1::u128::min(arg0.cost + ((arg1 as u128) * (arg2 as u128) + 1000000000 - 1) / 1000000000, 18446744073709551616);
    }

    public fun bluefin<T0, T1>(arg0: &mut Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v1 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v0);
            if (v1.output > 0) {
                let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v1.output, arg3);
                v1.output = usable(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v2), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v2));
            };
            v0 = v0 + 1;
        };
    }

    public fun book_deep_fee<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        check_deep_price(arg3);
        quote_book<T0, T1>(arg0, arg1, arg2, true, arg3, arg4);
    }

    public fun book_input_fee<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        quote_book<T0, T1>(arg0, arg1, arg2, false, 0, arg3);
    }

    public fun cetus<T0, T1>(arg0: &mut Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v1 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v0);
            if (v1.output > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1.output);
                v1.output = usable(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2));
            };
            v0 = v0 + 1;
        };
    }

    fun check_deep_price(arg0: u64) {
        assert!(arg0 > 0, 114);
    }

    public fun new(arg0: u64, arg1: vector<u16>) : Grid {
        let v0 = if (0x1::vector::is_empty<u16>(&arg1)) {
            vector[600, 1500, 3000, 5000, 7500, 10000]
        } else {
            arg1
        };
        let v1 = v0;
        let v2 = 0x1::vector::length<u16>(&v1);
        assert!(v2 <= 8, 111);
        let v3 = 0x1::vector::empty<Candidate>();
        let v4 = 0;
        while (v4 < v2) {
            let v5 = *0x1::vector::borrow<u16>(&v1, v4);
            assert!(v5 > 0 && (v5 as u128) <= 10000, 111);
            let v6 = (((arg0 as u128) * (v5 as u128) / 10000) as u64);
            if (v6 > 0) {
                let v7 = Candidate{
                    input  : v6,
                    output : v6,
                    cost   : 0,
                };
                0x1::vector::push_back<Candidate>(&mut v3, v7);
            };
            v4 = v4 + 1;
        };
        assert!(!0x1::vector::is_empty<Candidate>(&v3), 112);
        Grid{candidates: v3}
    }

    public fun pick(arg0: &Grid, arg1: u64) : (u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v3 = 0x1::vector::borrow<Candidate>(&arg0.candidates, v2);
            let v4 = (v3.input as u128) + v3.cost;
            if ((v3.output as u128) > v4 + (v1 as u128)) {
                v0 = v3.input;
                v1 = (((v3.output as u128) - v4) as u64);
            };
            v2 = v2 + 1;
        };
        assert!(v0 > 0 && v1 >= arg1, 113);
        (v0, v1)
    }

    fun quote_book<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v4 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v3);
            if (v4.output > 0) {
                let v5 = if (arg2 && arg3) {
                    v4.output / v1 * v1
                } else {
                    v4.output
                };
                v4.output = 0;
                if (v5 > 0 && (!arg2 || v5 >= v2)) {
                    let (v6, v7) = if (arg2) {
                        (v5, 0)
                    } else {
                        (0, v5)
                    };
                    let (v8, v9, v10) = if (arg3) {
                        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v6, v7, arg5)
                    } else {
                        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, v6, v7, arg5)
                    };
                    let v11 = if (arg2) {
                        v9
                    } else {
                        v8
                    };
                    let v12 = if (arg2) {
                        v5 - v8
                    } else {
                        v8
                    };
                    if (v12 >= v2 && v11 > 0) {
                        v4.output = v11;
                        add_deep_cost(v4, v10, arg4);
                    };
                };
            };
            v3 = v3 + 1;
        };
    }

    fun usable(arg0: bool, arg1: u64) : u64 {
        if (arg0) {
            0
        } else {
            arg1
        }
    }

    // decompiled from Move bytecode v7
}

