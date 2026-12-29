module 0xdf437dc622130d95022962c36199698beeecf4a961a7a5f4ded071ec3e3b05b3::d {
    struct Hop has copy, drop {
        a: u256,
        b: u256,
        c: u256,
    }

    struct Sized has copy, drop {
        x: u64,
    }

    struct Leg has copy, drop {
        h: Hop,
        same: bool,
        next: u8,
        a2b: bool,
        fee: u256,
        end: u256,
        l: u256,
        till: u256,
        dry: bool,
        xs: vector<u64>,
        ys: vector<u64>,
        full: vector<u256>,
        i: u64,
        n: u64,
        lot: u256,
        min: u256,
        base: u256,
        upto: u256,
    }

    fun advance(arg0: &mut Leg, arg1: u256, arg2: bool) : u256 {
        let (v0, v1, v2) = parts(&arg0.h);
        let v3 = v0 * arg1 / (v1 + arg1);
        if (arg0.next == 3) {
            let v4 = if (arg2) {
                arg0.upto
            } else {
                let v5 = if (arg0.a2b) {
                    arg1
                } else {
                    v3
                };
                arg0.base + v5
            };
            arg0.base = v4;
        } else {
            arg0.till = less(arg0.till, v3);
        };
        let v6 = if (arg2) {
            following(arg0)
        } else if (v1 + arg1 >= 170141183460469231731687303715884105728) {
            none()
        } else {
            let v7 = if (v2 == 0) {
                0
            } else if (v2 > arg1) {
                v2 - arg1
            } else {
                1
            };
            hop(v0 - v3, v1 + arg1, v7)
        };
        arg0.h = v6;
        v3
    }

    fun back(arg0: &Hop, arg1: u256) : u256 {
        if (arg1 == 0 || arg1 >= arg0.a) {
            return 0
        };
        let v0 = arg0.b * arg1 / (arg0.a - arg1);
        if (v0 == 0) {
            1
        } else {
            v0
        }
    }

    fun back_from(arg0: &vector<Leg>, arg1: u64, arg2: u256) : u256 {
        let v0 = if (0x1::vector::borrow<Leg>(arg0, arg1).a2b) {
            arg2
        } else {
            reach(&0x1::vector::borrow<Leg>(arg0, arg1).h, arg2)
        };
        let v1 = v0;
        while (arg1 > 0) {
            let v2 = arg1 - 1;
            arg1 = v2;
            let v3 = 0x1::vector::borrow<Leg>(arg0, v2);
            if (!v3.a2b) {
                v1 = lots_up(v3, v1);
            };
            let v4 = reach(&v3.h, v1);
            v1 = v4;
            if (v3.a2b) {
                v1 = lots_up(v3, v4);
                continue
            };
        };
        v1
    }

    fun beyond(arg0: u256, arg1: u256, arg2: bool) : bool {
        arg2 && arg0 < arg1 || arg0 > arg1
    }

    public fun bluefin<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::coin_reserves<T0, T1>(arg0);
        let v2 = if (arg1) {
            v1
        } else {
            v0
        };
        paid_from(curve(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5), v2)
    }

    public fun bolt<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg2: &0x2::clock::Clock, arg3: bool, arg4: u64) : Leg {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_config<T0>(arg0);
        let (v1, _, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_config_inner(&v0);
        let (v7, v8) = if (arg3) {
            let (v9, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_price<T1, T0>(arg1, arg2);
            let v11 = probe(v1, v9, 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg0), true, arg4);
            let v12 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulate_sell_swap<T0, T1>(arg0, arg1, arg2, v11);
            let (_, v14, _, _, _, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulation_result_inner(&v12);
            (v11, v14)
        } else {
            let (v22, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_price<T0, T1>(arg1, arg2);
            let (v24, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_base_liquidity_inner<T0>(arg0);
            let v26 = probe(v1, v22, v24, false, arg4);
            let v27 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulate_buy_swap<T0, T1>(arg0, arg1, arg2, v26);
            let (v28, _, _, _, _, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulation_result_inner(&v27);
            (v26, v28)
        };
        let v37 = 79228162514264337593543950336 * (v8 as u256) / (v7 as u256);
        assert!(v37 > 0 && v37 < 170141183460469231731687303715884105728, 102);
        one(hop(v37, 79228162514264337593543950336, (v7 as u256)), true)
    }

    public fun book<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) : Leg {
        assert!(arg3 > 0 && arg3 <= 9223372036854775807, 102);
        let (v0, v1) = if (arg2) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg0, arg3, 9223372036854775807, true, arg1)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg0, 1, arg3, false, arg1)
        };
        let v2 = v0;
        assert!(!0x1::vector::is_empty<u64>(&v2), 102);
        ladder(v2, v1, arg2, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun book_beside<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &Leg) : Leg {
        book<T0, T1>(arg0, arg1, arg2, break_even(&arg9.h, arg2, arg5), arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun book_beside2<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &Leg, arg10: &Leg) : Leg {
        let v0 = join(arg9.h, arg10.h);
        book<T0, T1>(arg0, arg1, arg2, break_even(&v0, arg2, arg5), arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun book_top<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) : Leg {
        assert!(arg6 > 0, 102);
        let (v0, v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg0, arg6, arg1);
        if (arg2) {
            ladder(v0, v1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
        } else {
            ladder(v2, v3, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
        }
    }

    fun break_even(arg0: &Hop, arg1: bool, arg2: u64) : u64 {
        let (v0, v1, _) = parts(arg0);
        let v3 = (arg2 as u256);
        assert!(v0 > 0 && v3 < 1000000000, 102);
        let v4 = if (arg1) {
            ceil(1000000000000000000 * v1, v0 * (1000000000 - v3))
        } else {
            1000000000000000000 * v0 / v1 * (1000000000 + v3)
        };
        if (arg1) {
            assert!(v4 <= (9223372036854775807 as u256), 102);
            (v4 as u64)
        } else if (v4 > (9223372036854775807 as u256)) {
            9223372036854775807
        } else {
            (v4 as u64)
        }
    }

    fun ceil(arg0: u256, arg1: u256) : u256 {
        (arg0 + arg1 - 1) / arg1
    }

    public fun cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, T1>(arg0);
        let v2 = if (arg1) {
            0x2::balance::value<T1>(v1)
        } else {
            0x2::balance::value<T0>(v0)
        };
        paid_from(curve(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5), v2)
    }

    public(friend) fun curve(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: vector<u64>, arg7: vector<u256>) : Leg {
        let v0 = (arg2 as u256);
        let v1 = one(none(), arg0 == arg4);
        if (v0 >= 1000000) {
            return v1
        };
        let v2 = (arg0 as u256);
        v1.a2b = arg3;
        v1.fee = 1000000 - v0;
        if (!0x1::vector::is_empty<u64>(&arg6)) {
            v1.next = 2;
            v1.n = 0x1::vector::length<u64>(&arg6);
            v1.xs = arg6;
            v1.end = (arg5 as u256);
        } else if (!0x1::vector::is_empty<u256>(&arg7)) {
            v1.next = 1;
            v1.n = 0x1::vector::length<u256>(&arg7);
            v1.full = arg7;
        };
        let v3 = (arg1 as u256);
        if (v1.n == 0) {
            v1.h = segment(v2, v3, v1.fee, arg3, 0);
            return v1
        };
        while (v1.i < v1.n) {
            let v4 = &mut v1;
            if (!take(v4, v3)) {
                break
            };
            if (beyond(v1.end, v2, arg3)) {
                v1.h = segment(v2, v3, v1.fee, arg3, v1.end);
                break
            };
        };
        v1
    }

    fun finish(arg0: vector<Leg>, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        let (v0, v1) = plan(arg0, arg1, arg2, arg3, arg4);
        assert!(v1 == 0, v1);
        let v2 = Sized{x: v0};
        0x2::event::emit<Sized>(v2);
        v0
    }

    fun following(arg0: &mut Leg) : Hop {
        if (arg0.next == 3) {
            return level(arg0)
        };
        if (arg0.next == 0 || arg0.i >= arg0.n) {
            return none()
        };
        let v0 = arg0.end;
        let v1 = arg0.l;
        if (take(arg0, v1) && beyond(arg0.end, v0, arg0.a2b)) {
            let v3 = segment(v0, v1, arg0.fee, arg0.a2b, arg0.end);
            within(arg0, v3)
        } else {
            none()
        }
    }

    fun gap(arg0: u256, arg1: u256) : u256 {
        if (arg0 > arg1 + 1) {
            arg0 - arg1
        } else {
            1
        }
    }

    fun hop(arg0: u256, arg1: u256, arg2: u256) : Hop {
        Hop{
            a : arg0,
            b : arg1,
            c : arg2,
        }
    }

    fun isqrt(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
        let v0 = 1;
        let v1 = 128;
        while (v1 > 0) {
            if (arg0 >> v1 > 0) {
                arg0 = arg0 >> v1;
                v0 = v0 + (v1 as u16);
            };
            v1 = v1 >> 1;
        };
        let v2 = 1 << (((v0 + 1) / 2) as u8);
        loop {
            let v3 = v2 + arg0 / v2 >> 1;
            if (v3 >= v2) {
                break
            };
            v2 = v3;
        };
        v2
    }

    fun join(arg0: Hop, arg1: Hop) : Hop {
        let v0 = arg0.a + arg1.b;
        Hop{
            a : arg0.a * arg1.a / v0,
            b : ceil(arg0.b * arg1.b, v0),
            c : least(arg0.c, back(&arg0, arg1.c)),
        }
    }

    public(friend) fun ladder(arg0: vector<u64>, arg1: vector<u64>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) : Leg {
        let v0 = 0x1::u64::min(0x1::u64::min(0x1::vector::length<u64>(&arg0), 0x1::vector::length<u64>(&arg1)), arg6);
        let v1 = (arg5 as u256);
        if (v1 >= 1000000000) {
            v0 = 0;
        };
        let v2 = 0;
        let v3 = 0;
        while (v3 < v0) {
            if (arg2 && *0x1::vector::borrow<u64>(&arg0, v3) >= arg3 || *0x1::vector::borrow<u64>(&arg0, v3) <= arg3) {
                v2 = v2 + (*0x1::vector::borrow<u64>(&arg1, v3) as u256);
            };
            v3 = v3 + 1;
        };
        let v4 = v2 > 0 && v2 >= (arg4 as u256);
        let v5 = one(none(), v4);
        v5.next = 3;
        v5.a2b = arg2;
        v5.fee = v1;
        v5.xs = arg0;
        v5.ys = arg1;
        v5.n = v0;
        v5.lot = (arg7 as u256);
        v5.min = (arg8 as u256);
        let v6 = &mut v5;
        v5.h = level(v6);
        v5
    }

    fun lasts(arg0: vector<Leg>, arg1: u256) : bool {
        let v0 = arg1;
        let v1 = 0;
        /* label 1 */
        while (v1 < 0x1::vector::length<Leg>(&arg0)) {
            let v2 = 0x1::vector::borrow_mut<Leg>(&mut arg0, v1);
            let v3 = 0;
            loop {
                let (v4, _, v6) = parts(&v2.h);
                if (v4 == 0) {
                    break
                };
                if (v6 == 0 || v0 <= v6) {
                    v3 = v3 + output(&v2.h, v0);
                    /* label 9 */
                    v0 = v3;
                    v1 = v1 + 1;
                    /* goto 1 */
                    continue
                };
                let v7 = advance(v2, v6, true);
                v3 = v3 + v7;
                v0 = v0 - v6;
            };
            if (v2.dry) {
                return false
            };
            /* goto 9 */
        };
        true
    }

    fun least(arg0: u256, arg1: u256) : u256 {
        if (arg0 == 0 || arg1 > 0 && arg1 < arg0) {
            arg1
        } else {
            arg0
        }
    }

    fun less(arg0: u256, arg1: u256) : u256 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    fun level(arg0: &mut Leg) : Hop {
        while (arg0.i < arg0.n) {
            let v0 = (*0x1::vector::borrow<u64>(&arg0.xs, arg0.i) as u256);
            let v1 = (*0x1::vector::borrow<u64>(&arg0.ys, arg0.i) as u256);
            arg0.i = arg0.i + 1;
            if (v0 == 0 || v1 == 0) {
                continue
            };
            arg0.upto = arg0.upto + v1;
            let v2 = if (arg0.a2b) {
                1000000000 - arg0.fee
            } else {
                1000000000 + arg0.fee
            };
            let v3 = v0 * v2;
            let (v4, v5) = if (arg0.a2b) {
                (79228162514264337593543950336 * v3 / 1000000000000000000, v1)
            } else {
                (79228162514264337593543950336 * 1000000000000000000 / v3, ceil(v1 * v3, 1000000000000000000))
            };
            if (v4 >= 170141183460469231731687303715884105728) {
                return none()
            };
            let v6 = if (v5 > 18446744073709551615) {
                18446744073709551615
            } else {
                v5
            };
            return hop(v4, 79228162514264337593543950336, v6)
        };
        none()
    }

    fun lots_up(arg0: &Leg, arg1: u256) : u256 {
        if (arg0.next != 3 || arg0.lot == 0) {
            return arg1
        };
        ceil(arg0.base + arg1, arg0.lot) * arg0.lot - arg0.base
    }

    public fun magma<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::balances<T0, T1>(arg0);
        let v2 = if (arg1) {
            v1
        } else {
            v0
        };
        paid_from(curve(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg0), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg0), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5), v2)
    }

    public fun momentum<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::reserves<T0, T1>(arg0);
        let v2 = if (arg1) {
            v1
        } else {
            v0
        };
        paid_from(curve(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5), v2)
    }

    fun moved(arg0: u256, arg1: u64, arg2: bool) : u256 {
        if (arg1 >> 19 != 0 || arg0 >= 340282366920938463463374607431768211456) {
            return 0
        };
        if (arg1 == 0) {
            return arg0
        };
        let v0 = if (arg2) {
            vector[79224201403219477170569942573, 79220240490215316061937756560, 79212319258289487113226433916, 79196479170490597288862688490, 79164808496886665658930780291, 79101505139923049997807806614, 78975050245229982702767995059, 78722746600537056721934508529, 78220554859095770638340573243, 77225761753129597550065289036, 75273969370139069689486932537, 71517125791179246722882903167, 64556580881331167221767657719, 52601903197458624361810746399, 34923947901690145425342545398, 15394552875315951095595078917, 2991262837734375505310244436, 112935262922445818024280873, 160982827401375763736068]
        } else {
            vector[79232123823359799118286999567, 79236085330515764027303304731, 79244008939048815603706035061, 79259858533276714757314932305, 79291567232598584799939703904, 79355022692464371645785046466, 79482085999252804386437311141, 79736823300114093921829183326, 80248749790819932309965073892, 81282483887344747381513967011, 83390072131320151908154831281, 87770609709833776024991924138, 97234110755111693312479820773, 119332217159966728226237229890, 179736315981702064433883588727, 407748233172238350107850275304, 2098478828474011932436660412517, 55581415166113811149459800483533, 38992368544603139932233054999993551]
        };
        let v1 = v0;
        let v2 = arg0;
        let v3 = 0;
        while (arg1 > 0) {
            if (arg1 & 1 == 1) {
                let v4 = v2 * *0x1::vector::borrow<u256>(&v1, v3) >> 96;
                v2 = v4;
                if (v4 >= 340282366920938463463374607431768211456) {
                    return 0
                };
            };
            arg1 = arg1 >> 1;
            v3 = v3 + 1;
        };
        v2
    }

    fun none() : Hop {
        hop(0, 1, 1)
    }

    fun one(arg0: Hop, arg1: bool) : Leg {
        Leg{
            h    : arg0,
            same : arg1,
            next : 0,
            a2b  : true,
            fee  : 0,
            end  : 0,
            l    : 0,
            till : 170141183460469231731687303715884105728,
            dry  : false,
            xs   : vector[],
            ys   : vector[],
            full : vector[],
            i    : 0,
            n    : 0,
            lot  : 0,
            min  : 0,
            base : 0,
            upto : 0,
        }
    }

    fun output(arg0: &Hop, arg1: u256) : u256 {
        let (v0, v1, _) = parts(arg0);
        v0 * arg1 / (v1 + arg1)
    }

    public(friend) fun paid_from(arg0: Leg, arg1: u64) : Leg {
        let v0 = (arg1 as u256);
        arg0.till = less(v0, v0 / 1000000 + 1);
        let v1 = &mut arg0;
        arg0.h = within(v1, arg0.h);
        arg0
    }

    public(friend) fun pair(arg0: u256, arg1: u256, arg2: u64, arg3: bool) : Leg {
        let v0 = (arg2 as u256);
        let v1 = if (v0 >= 1000000) {
            true
        } else if (arg0 == 0) {
            true
        } else if (arg0 >= 170141183460469231731687303715884105728) {
            true
        } else {
            arg1 >= 170141183460469231731687303715884105728
        };
        if (v1) {
            return one(none(), false)
        };
        let v2 = ceil(arg0 * 1000000, 1000000 - v0);
        let v3 = if (v2 < 170141183460469231731687303715884105728) {
            hop(arg1, v2, 0)
        } else {
            none()
        };
        one(v3, arg3)
    }

    fun parts(arg0: &Hop) : (u256, u256, u256) {
        (arg0.a, arg0.b, arg0.c)
    }

    public(friend) fun plan(arg0: vector<Leg>, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : (u64, u64) {
        if (arg1 > 0) {
            if (arg1 <= arg3) {
                let v0 = &arg0;
                let v1 = 0;
                let v2;
                while (v1 < 0x1::vector::length<Leg>(v0)) {
                    if (!0x1::vector::borrow<Leg>(v0, v1).same) {
                        v2 = false;
                        /* label 8 */
                        /* label 9 */
                        if (v2 && lasts(arg0, (arg1 as u256))) {
                            return (arg1, 0)
                        };
                        let (v3, v4, v5) = walk(arg0, (arg3 as u256));
                        let v6 = v5;
                        if (v3 == 0 || v4 <= v3) {
                            return (0, 102)
                        };
                        if (v3 < (arg2 as u256) || v4 - v3 < (arg4 as u256)) {
                            return (0, 103)
                        };
                        let v7 = &v6;
                        let v8 = 0;
                        let v9;
                        while (v8 < 0x1::vector::length<Leg>(v7)) {
                            let v10 = 0x1::vector::borrow<Leg>(v7, v8);
                            if (v10.next == 3 && v10.base < v10.min) {
                                v9 = true;
                                /* label 34 */
                                if (v9) {
                                    return (0, 103)
                                };
                                return ((v3 as u64), 0)
                            };
                            v8 = v8 + 1;
                        };
                        v9 = false;
                        /* goto 34 */
                    } else {
                        v1 = v1 + 1;
                    };
                };
                v2 = true;
                /* goto 8 */
            } else {
                /* goto 9 */
            };
        } else {
            /* goto 9 */
        };
    }

    fun probe(arg0: u64, arg1: u128, arg2: u64, arg3: bool, arg4: u64) : u64 {
        assert!(arg0 > 0 && arg1 > 0, 102);
        let v0 = (arg1 as u256);
        let v1 = if (arg4 == 0) {
            (arg2 as u256) * v0 / 1000000000000000000 / 4
        } else {
            0x1::u256::min((arg2 as u256) * v0 / 1000000000000000000, (arg4 as u256))
        };
        let v2 = 0x1::u256::min(v1, 18446744073709551615);
        let v3 = if (arg3) {
            v2
        } else {
            v2 * 1000000000000000000 / v0
        };
        assert!(v3 >= 1000, 102);
        (v2 as u64)
    }

    fun reach(arg0: &Hop, arg1: u256) : u256 {
        let (v0, v1, _) = parts(arg0);
        if (arg1 + 2 >= v0) {
            return 18446744073709551615
        };
        let v3 = ceil(v1 * (arg1 + 2), v0 - arg1 - 2) + 2;
        if (v3 < 18446744073709551615) {
            v3
        } else {
            18446744073709551615
        }
    }

    fun round_to_lot(arg0: &vector<Leg>, arg1: u256) : u256 {
        let v0 = 0x1::vector::empty<u256>();
        0x1::vector::push_back<u256>(&mut v0, arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<Leg>(arg0)) {
            0x1::vector::push_back<u256>(&mut v0, output(&0x1::vector::borrow<Leg>(arg0, v1).h, *0x1::vector::borrow<u256>(&v0, v1)));
            v1 = v1 + 1;
        };
        while (v1 > 0) {
            let v2 = v1 - 1;
            v1 = v2;
            let v3 = 0x1::vector::borrow<Leg>(arg0, v2);
            if (v3.next == 3 && v3.lot > 0) {
                let v4 = if (v3.a2b) {
                    *0x1::vector::borrow<u256>(&v0, v2)
                } else {
                    *0x1::vector::borrow<u256>(&v0, v2 + 1)
                };
                let v5 = v3.base + v4;
                let v6 = v5 - v5 % v3.lot;
                if (v6 > v3.base) {
                    let v7 = back_from(arg0, v2, v6 - v3.base);
                    if (v7 > 0 && v7 < arg1) {
                        return v7
                    } else {
                        continue
                    };
                };
                continue
            };
        };
        arg1
    }

    fun segment(arg0: u256, arg1: u256, arg2: u256, arg3: bool, arg4: u256) : Hop {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg0 >= 340282366920938463463374607431768211456) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg1 >= 340282366920938463463374607431768211456) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            arg4 >= 340282366920938463463374607431768211456
        };
        if (v0) {
            return none()
        };
        let v1 = 0;
        let (v2, v3) = if (arg3) {
            let v4 = ceil(arg1 << 64, arg0);
            if (arg4 > 0) {
                v1 = gap((arg1 << 64) / arg4, v4);
            };
            (arg1 * arg0 >> 64, v4)
        } else {
            let v5 = ceil(arg1 * arg0, 18446744073709551616);
            if (arg4 > 0) {
                v1 = gap(arg1 * arg4 >> 64, v5);
            };
            ((arg1 << 64) / arg0, v5)
        };
        let v6 = ceil(v3 * 1000000, arg2);
        if (v2 >= 170141183460469231731687303715884105728 || v6 >= 170141183460469231731687303715884105728) {
            return none()
        };
        let v7 = v1 * 1000000 / arg2;
        let v8 = if (v7 > 18446744073709551615) {
            18446744073709551615
        } else {
            v7
        };
        hop(v2, v6, v8)
    }

    public fun size2(arg0: Leg, arg1: Leg, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : u64 {
        let v0 = 0x1::vector::empty<Leg>();
        let v1 = &mut v0;
        0x1::vector::push_back<Leg>(v1, arg0);
        0x1::vector::push_back<Leg>(v1, arg1);
        finish(v0, arg2, arg3, arg4, arg5)
    }

    public fun size3(arg0: Leg, arg1: Leg, arg2: Leg, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let v0 = 0x1::vector::empty<Leg>();
        let v1 = &mut v0;
        0x1::vector::push_back<Leg>(v1, arg0);
        0x1::vector::push_back<Leg>(v1, arg1);
        0x1::vector::push_back<Leg>(v1, arg2);
        finish(v0, arg3, arg4, arg5, arg6)
    }

    public fun size4(arg0: Leg, arg1: Leg, arg2: Leg, arg3: Leg, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : u64 {
        let v0 = 0x1::vector::empty<Leg>();
        let v1 = &mut v0;
        0x1::vector::push_back<Leg>(v1, arg0);
        0x1::vector::push_back<Leg>(v1, arg1);
        0x1::vector::push_back<Leg>(v1, arg2);
        0x1::vector::push_back<Leg>(v1, arg3);
        finish(v0, arg4, arg5, arg6, arg7)
    }

    public fun suidex<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::reserves<T0, T1>(arg0);
        let v2 = if (arg1) {
            v1
        } else {
            v0
        };
        paid_from(curve(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg0), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg0), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5), v2)
    }

    fun take(arg0: &mut Leg, arg1: u256) : bool {
        let v0 = arg0.i;
        arg0.i = v0 + 1;
        let (v1, v2, v3) = if (arg0.next == 1) {
            let v4 = *0x1::vector::borrow<u256>(&arg0.full, v0);
            (v4 >> 128, v4 >> 127 & 1 == 1, v4 & 170141183460469231731687303715884105728 - 1)
        } else {
            let v5 = *0x1::vector::borrow<u64>(&arg0.xs, v0);
            (moved(arg0.end, v5 & 16777215, arg0.a2b), v5 >> 63 == 1, ((v5 >> 24 & 4294967295) as u256) << ((v5 >> 56 & 127) as u8))
        };
        arg0.end = v1;
        let v6 = if (v2 == arg0.a2b) {
            arg1 + v3
        } else if (arg1 > v3) {
            arg1 - v3
        } else {
            0
        };
        arg0.l = v6;
        v1 > 0 && v1 < 340282366920938463463374607431768211456
    }

    public fun turbos<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: u128, arg3: u128, arg4: vector<u64>, arg5: vector<u256>) : Leg {
        let (v0, v1) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_balance<T0, T1, T2>(arg0);
        let v2 = if (arg1) {
            v1
        } else {
            v0
        };
        paid_from(curve(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg0), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg0) as u64), arg1, arg2, arg3, arg4, arg5), v2)
    }

    fun usable(arg0: &Hop) : bool {
        let (v0, _, _) = parts(arg0);
        v0 > 0
    }

    public(friend) fun walk(arg0: vector<Leg>, arg1: u256) : (u256, u256, vector<Leg>) {
        let v0 = 0x1::vector::length<Leg>(&arg0);
        let v1 = &arg0;
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<Leg>(v1)) {
            if (0x1::vector::borrow<Leg>(v1, v2).lot > 0) {
                v3 = true;
                /* label 6 */
                let v4 = 0;
                let v5 = 0;
                let v6 = 0x1::vector::empty<Leg>();
                let v7 = 0;
                let v8 = 0;
                let v9 = 0;
                /* label 7 */
                while (v9 < 64) {
                    v9 = v9 + 1;
                    let v10 = &arg0;
                    let v11 = 0;
                    let v12;
                    while (v11 < 0x1::vector::length<Leg>(v10)) {
                        if (!usable(&0x1::vector::borrow<Leg>(v10, v11).h)) {
                            v12 = true;
                            /* label 14 */
                            if (v12) {
                                /* goto 63 */
                                break
                            };
                            let v13 = 0x1::vector::borrow<Leg>(&arg0, 0).h;
                            let (_, _, v16) = parts(&v13);
                            let v17 = v16;
                            let v18 = if (v16 > 0) {
                                0
                            } else {
                                v0
                            };
                            let v19 = v18;
                            let v20 = 1;
                            while (v20 < v0) {
                                let v21 = 0x1::vector::borrow<Leg>(&arg0, v20).h;
                                let (_, _, v24) = parts(&v21);
                                let v25 = back(&v13, v24);
                                if (v25 > 0 && (v16 == 0 || v25 < v16)) {
                                    v17 = v25;
                                    v19 = v20;
                                };
                                let v26 = v13;
                                v13 = join(v26, v21);
                                v20 = v20 + 1;
                            };
                            let (v27, v28, _) = parts(&v13);
                            if (v27 <= v28) {
                                /* goto 63 */
                                break
                            };
                            if (v17 == 0 || v17 >= arg1 - v4) {
                                v17 = arg1 - v4;
                                v19 = v0;
                            };
                            let v30 = (v28 + v17) * (v28 + v17) >= v27 * v28;
                            let v31 = v30 || v19 == v0;
                            if (v3 && !v31) {
                                v6 = arg0;
                            };
                            let v32 = if (v31) {
                                let v33 = if (v30) {
                                    isqrt(v27 * v28) - v28
                                } else {
                                    v17
                                };
                                let v34 = if (v33 < v17) {
                                    v33
                                } else {
                                    v17
                                };
                                round_to_lot(&arg0, v34)
                            } else {
                                whole_level(&arg0, v19, v17, arg1 - v4)
                            };
                            v7 = v32;
                            if (v32 == 0) {
                                /* goto 63 */
                                break
                            };
                            let v35 = v32;
                            let v36 = 0;
                            while (v36 < v0) {
                                let v37 = 0x1::vector::borrow_mut<Leg>(&mut arg0, v36);
                                let v38 = !v31 && v36 == v19;
                                v35 = advance(v37, v35, v38);
                                v36 = v36 + 1;
                            };
                            v8 = v35;
                            let v39 = v4 + v32;
                            v4 = v39;
                            let v40 = v5 + v35;
                            v5 = v40;
                            if (v31) {
                                return (v39, v40, arg0)
                            } else {
                                /* goto 7 */
                                continue
                            };
                        };
                        v11 = v11 + 1;
                    };
                    v12 = false;
                    /* goto 14 */
                };
                /* label 63 */
                if (0x1::vector::is_empty<Leg>(&v6) || v7 == 0) {
                    return (v4, v5, arg0)
                };
                let v41 = round_to_lot(&v6, v7);
                if (v41 == v7) {
                    return (v4, v5, arg0)
                };
                let v42 = v41;
                let v43 = 0;
                while (v43 < 0x1::vector::length<Leg>(&v6)) {
                    let v44 = 0x1::vector::borrow_mut<Leg>(&mut v6, v43);
                    v42 = advance(v44, v42, false);
                    v43 = v43 + 1;
                };
                return (v4 - v7 + v41, v5 - v8 + v42, v6)
            };
            v2 = v2 + 1;
        };
        v3 = false;
        /* goto 6 */
    }

    fun whole_level(arg0: &vector<Leg>, arg1: u64, arg2: u256, arg3: u256) : u256 {
        if (0x1::vector::borrow<Leg>(arg0, arg1).next != 3) {
            return arg2
        };
        let v0 = back_from(arg0, arg1, gap(0x1::vector::borrow<Leg>(arg0, arg1).upto, 0x1::vector::borrow<Leg>(arg0, arg1).base));
        if (v0 > arg2 && v0 <= arg3) {
            v0
        } else {
            arg2
        }
    }

    fun within(arg0: &mut Leg, arg1: Hop) : Hop {
        let (v0, v1, v2) = parts(&arg1);
        let v3 = arg0.till;
        if (v0 <= v3) {
            return arg1
        };
        let v4 = 0x1::u256::min(v1 * v3 / (v0 - v3), 18446744073709551615);
        if (v2 > 0 && v2 <= v4) {
            return arg1
        };
        arg0.next = 0;
        arg0.dry = true;
        if (v4 == 0) {
            none()
        } else {
            hop(v0, v1, v4)
        }
    }

    // decompiled from Move bytecode v7
}

