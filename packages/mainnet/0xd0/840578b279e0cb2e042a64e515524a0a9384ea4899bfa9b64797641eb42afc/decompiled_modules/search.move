module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search {
    struct Trip has copy, drop {
        buy: u64,
        cross: u64,
        cross_a2b: bool,
        sell: u64,
    }

    struct Found has copy, drop {
        trip: Trip,
        size: u64,
        gain: u64,
    }

    struct Plan has copy, drop {
        trip: Trip,
        size: u64,
        out: u64,
        deep: u64,
        bought: u64,
    }

    struct Deal has copy, drop {
        spare: vector<Spare>,
        puts: vector<u64>,
        gave: vector<u64>,
        looks: u64,
        left: u64,
        plan: Plan,
        start: u64,
        most: u64,
        least: u64,
        tries: u64,
    }

    struct Spare has copy, drop {
        puts: vector<u64>,
        gave: vector<u64>,
        left: u64,
        plan: Plan,
    }

    public fun out(arg0: &Plan) : u64 {
        arg0.out
    }

    fun again(arg0: &Deal, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>) : u64 {
        let v0 = &arg0.plan;
        let v1 = legs(v0);
        let v2 = 0;
        let v3 = 0;
        let v4 = v0.size;
        while (v2 < v1) {
            let (v5, v6) = leg(v0, arg1, v2);
            let v7 = *0x1::vector::borrow<u64>(&arg0.gave, v2);
            let v8 = if (v7 != 18446744073709551615) {
                (((v7 as u256) * (0x1::u64::min(v4, *0x1::vector::borrow<u64>(&arg0.puts, v2)) as u256) / (*0x1::vector::borrow<u64>(&arg0.puts, v2) as u256)) as u64)
            } else {
                let v9 = if (v2 == 1 && v1 == 3) {
                    0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg2, v0.trip.cross)
                } else {
                    0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, v5)
                };
                let (v10, v11, _) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::fill(v9, v6, v4);
                if (v2 == 0) {
                    v3 = v11;
                };
                v10
            };
            v4 = v8 - 0x1::u64::min(v8, 2 + 1);
            v2 = v2 + 1;
        };
        let v13 = sum(v4, v3);
        let v14 = v0.size + v0.deep;
        if (v13 > v14) {
            v13 - v14
        } else {
            0
        }
    }

    public(friend) fun agreed(arg0: &Deal) : &Plan {
        &arg0.plan
    }

    fun align(arg0: &0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve, arg1: u128, arg2: &Plan, arg3: u64, arg4: u64, arg5: u64) : u64 {
        let v0 = (arg1 as u256);
        let v1 = (3000000 as u256);
        let v2 = (arg4 as u256) * 1000000;
        let v3 = (arg2.size as u256);
        if (v2 <= v1 || v2 >= v0 + v1) {
            return arg2.size
        };
        if (arg2.bought == 0) {
            return arg2.size
        };
        let v4 = (arg3 as u256) * 1000000;
        let v5 = (arg2.bought as u256);
        let v6 = (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::lot(arg0) as u256);
        let v7 = v4 * v6 / v5;
        let (v8, v9) = if (!0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::is_book(arg0) || v7 * 2 < v0) {
            (v3 * (v2 - v1) / v4 + 1, v3 * (v0 + v1 - v2) / v4 + 1)
        } else {
            if (v7 == v0) {
                return arg2.size
            };
            let (v10, v11) = if (v7 > v0) {
                ((v2 - v1) / (v7 - v0), (v0 + v1 - v2) / (v7 - v0) + 1)
            } else {
                ((v0 + v1 - v2) / (v0 - v7) + 1, (v2 - v1) / (v0 - v7))
            };
            (v3 * v6 * v10 / v5, v3 * v6 * v11 / v5)
        };
        if (arg5 == 0 || arg5 == 2 && v8 < v9) {
            if (v8 < v3) {
                ((v3 - v8) as u64)
            } else {
                arg2.size
            }
        } else {
            (0x1::u256::min(v3 + v9, (36028797018963967 as u256)) as u64)
        }
    }

    public(friend) fun ask(arg0: &Deal, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64) : (u64, bool, u64, bool) {
        let (v0, v1) = leg(&arg0.plan, arg1, arg2);
        (v0, v1, *0x1::vector::borrow<u64>(&arg0.puts, arg2), *0x1::vector::borrow<u64>(&arg0.gave, arg2) != 18446744073709551615)
    }

    fun best(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64) : (Trip, u64) {
        let (v0, v1) = if (arg2 == 4) {
            let v2 = 0x1::vector::empty<u64>();
            let v3 = &mut v2;
            0x1::vector::push_back<u64>(v3, 255);
            0x1::vector::push_back<u64>(v3, 255);
            0x1::vector::push_back<u64>(v3, 255);
            0x1::vector::push_back<u64>(v3, 255);
            (vector[0, 0, 0, 0], v2)
        } else {
            (vector[], vector[])
        };
        let v4 = v1;
        let v5 = v0;
        let v6 = 0x1::vector::length<u64>(&v5);
        while (v6 < arg2) {
            0x1::vector::push_back<u64>(&mut v5, 0);
            0x1::vector::push_back<u64>(&mut v4, 255);
            v6 = v6 + 1;
        };
        let v7 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0);
        v6 = 0;
        while (v6 < v7) {
            let v8 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v6);
            let v9 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v8) == 0;
            let v10 = if (v9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v8)
            } else {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v8)
            };
            let v11 = (v10 as u64);
            let v12 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v8, v9, arg3);
            if (v12 > *0x1::vector::borrow<u64>(&v5, v11)) {
                *0x1::vector::borrow_mut<u64>(&mut v5, v11) = *0x1::vector::borrow<u64>(&v5, v11);
                *0x1::vector::borrow_mut<u64>(&mut v4, v11) = *0x1::vector::borrow<u64>(&v4, v11);
                *0x1::vector::borrow_mut<u64>(&mut v5, v11) = v12;
                *0x1::vector::borrow_mut<u64>(&mut v4, v11) = v6;
            } else if (v12 > *0x1::vector::borrow<u64>(&v5, v11)) {
                *0x1::vector::borrow_mut<u64>(&mut v5, v11) = v12;
                *0x1::vector::borrow_mut<u64>(&mut v4, v11) = v6;
            };
            v6 = v6 + 1;
        };
        v6 = 0;
        while (v6 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1)) {
            let v13 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, v6);
            let v14 = (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v13) as u64);
            let v15 = (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v13) as u64);
            if (*0x1::vector::borrow<u64>(&v5, v14) > 0) {
                let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v13, true, *0x1::vector::borrow<u64>(&v5, v14));
                if (v16 > *0x1::vector::borrow<u64>(&v5, v15)) {
                    *0x1::vector::borrow_mut<u64>(&mut v5, v15) = v16;
                    *0x1::vector::borrow_mut<u64>(&mut v4, v15) = v6;
                    *0x1::vector::borrow_mut<u64>(&mut v4, v15) = v14;
                };
            };
            if (*0x1::vector::borrow<u64>(&v5, v15) > 0) {
                let v17 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v13, false, *0x1::vector::borrow<u64>(&v5, v15));
                if (v17 > *0x1::vector::borrow<u64>(&v5, v14)) {
                    *0x1::vector::borrow_mut<u64>(&mut v5, v14) = v17;
                    *0x1::vector::borrow_mut<u64>(&mut v4, v14) = v6;
                    *0x1::vector::borrow_mut<u64>(&mut v4, v14) = v15;
                };
            };
            v6 = v6 + 1;
        };
        let v18 = Trip{
            buy       : 255,
            cross     : 255,
            cross_a2b : false,
            sell      : 255,
        };
        let v19 = 0;
        let v20 = v19;
        v6 = 0;
        while (v6 < v7) {
            let v21 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v6);
            let v22 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v21) == 0;
            let v23 = if (v22) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v21)
            } else {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v21)
            };
            let v24 = (v23 as u64);
            let (v25, v26) = if (*0x1::vector::borrow<u64>(&v4, v24) == v6) {
                (*0x1::vector::borrow<u64>(&v5, v24), *0x1::vector::borrow<u64>(&v4, v24))
            } else {
                (*0x1::vector::borrow<u64>(&v5, v24), *0x1::vector::borrow<u64>(&v4, v24))
            };
            let v27 = *0x1::vector::borrow<u64>(&v5, v24) > v25;
            let v28 = if (v27) {
                *0x1::vector::borrow<u64>(&v5, v24)
            } else {
                v25
            };
            if (v28 > 0) {
                let v29 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v21, v22, v28);
                if (v29 > v19) {
                    v20 = v29;
                    let v30 = if (v27) {
                        let v31 = *0x1::vector::borrow<u64>(&v4, v24);
                        Trip{buy: *0x1::vector::borrow<u64>(&v4, *0x1::vector::borrow<u64>(&v4, v24)), cross: v31, cross_a2b: (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, v31)) as u64) == v24, sell: v6}
                    } else {
                        Trip{buy: v26, cross: 255, cross_a2b: false, sell: v6}
                    };
                    v18 = v30;
                };
            };
            v6 = v6 + 1;
        };
        (v18, v20)
    }

    fun book_between(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &Trip) : bool {
        arg1.cross != 255 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::is_book(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg1.cross))
    }

    public fun bought(arg0: &Plan) : u64 {
        arg0.bought
    }

    public(friend) fun deal(arg0: Plan, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : Deal {
        Deal{
            spare : 0x1::vector::empty<Spare>(),
            puts  : puts(&arg0, arg1),
            gave  : unsaid(&arg0),
            looks : arg5,
            left  : gain(&arg0),
            plan  : arg0,
            start : arg2,
            most  : arg3,
            least : arg4,
            tries : 0,
        }
    }

    public fun deep(arg0: &Plan) : u64 {
        arg0.deep
    }

    fun drop_lots(arg0: &mut vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: u64) : bool {
        let v0 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg1);
        if (!0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::is_book(v0) || 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::lot(v0) == 1) {
            return false
        };
        *0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg1) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v0), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v0));
        true
    }

    public(friend) fun expanded(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) : Plan {
        let (v0, _, v2) = seek(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        if (v2 != 0) {
            abort v2
        };
        v0
    }

    fun fall_back(arg0: &mut Deal, arg1: u64) {
        if (!0x1::vector::is_empty<Spare>(&arg0.spare) && 0x1::vector::borrow<Spare>(&arg0.spare, 0).left > arg0.left) {
            let Spare {
                puts : v0,
                gave : v1,
                left : v2,
                plan : v3,
            } = 0x1::vector::pop_back<Spare>(&mut arg0.spare);
            arg0.puts = v0;
            arg0.gave = v1;
            arg0.left = v2;
            arg0.plan = v3;
        } else if (arg1 != 0) {
            abort arg1
        };
    }

    fun gain(arg0: &Plan) : u64 {
        arg0.out - arg0.size - arg0.deep
    }

    fun gain_of(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: &Trip, arg3: u64) : u64 {
        let v0 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.buy);
        let v1 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.sell);
        let v2 = if (arg2.cross == 255) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v0) == 0, arg3)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg2.cross), arg2.cross_a2b, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v0) == 0, arg3))
        };
        let v3 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v1) == 0, v2);
        if (v3 > arg3) {
            v3 - arg3
        } else {
            0
        }
    }

    fun golden(arg0: u64) : u64 {
        arg0 / 1000 * 618 + arg0 % 1000 * 618 / 1000
    }

    public(friend) fun hear(arg0: &mut Deal, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg3: u64, arg4: u64, arg5: u64) : bool {
        let v0 = gain(&arg0.plan);
        *0x1::vector::borrow_mut<u64>(&mut arg0.gave, arg3) = 0x1::u64::min(arg5, 18446744073709551615 - 1);
        if (!short(arg4, arg5) && arg0.left == v0) {
            return true
        };
        arg0.left = again(arg0, arg1, arg2);
        let v1 = thin(arg0.left, arg0.least);
        if (arg0.tries == arg0.looks) {
            fall_back(arg0, v1);
            return true
        };
        v1 == 0 && arg0.left + 0x1::u64::max(v0 / 10, arg0.least * 4) >= v0
    }

    public(friend) fun input(arg0: &Plan, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64) : u64 {
        if (arg2 == 0) {
            return arg0.size
        };
        if (arg2 == 1) {
            return arg0.bought
        };
        let (v0, _, _) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::fill(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg0.trip.cross), arg0.trip.cross_a2b, arg0.bought);
        v0
    }

    public(friend) fun left(arg0: &Deal) : u64 {
        arg0.left
    }

    public fun leg(arg0: &Plan, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64) : (u64, bool) {
        if (arg2 == 0) {
            (arg0.trip.buy, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg0.trip.buy)) == 0)
        } else if (arg2 == 1 && arg0.trip.cross != 255) {
            (0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1) + arg0.trip.cross, arg0.trip.cross_a2b)
        } else {
            (arg0.trip.sell, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg0.trip.sell)) == 0)
        }
    }

    public fun legs(arg0: &Plan) : u64 {
        if (arg0.trip.cross == 255) {
            2
        } else {
            3
        }
    }

    fun missed(arg0: u64, arg1: u64) : u64 {
        told(1, ((((arg0 - arg1) as u128) * 1000000 / (arg0 as u128)) as u64))
    }

    fun narrow(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: &Found, arg3: u64, arg4: u64) : u64 {
        let v0 = 0x1::u64::min(arg4, arg2.size * 2);
        let v1 = 0x1::u64::max(arg3, 0x1::u64::min(arg2.size, arg4) / 2);
        let v2 = v0 - golden(v0 - v1);
        let v3 = v1 + golden(v0 - v1);
        let v4 = v3;
        let v5 = v2;
        let v6 = gain_of(arg0, arg1, &arg2.trip, v3);
        let v7 = gain_of(arg0, arg1, &arg2.trip, v2);
        let v8 = 0;
        while (v8 < 16) {
            if (v7 >= v6) {
                let v9 = v4;
                v4 = v5;
                v6 = v7;
                let v10 = v9 - golden(v9 - v1);
                v5 = v10;
                v7 = gain_of(arg0, arg1, &arg2.trip, v10);
            } else {
                let v11 = v5;
                v5 = v4;
                v7 = v6;
                let v12 = v11 + golden(v0 - v11);
                v4 = v12;
                v6 = gain_of(arg0, arg1, &arg2.trip, v12);
            };
            v8 = v8 + 1;
        };
        let (v13, v14) = if (v7 >= v6) {
            (v5, v7)
        } else {
            (v4, v6)
        };
        let v15 = v14;
        let v16 = v13;
        let v17 = gain_of(arg0, arg1, &arg2.trip, v0);
        if (v17 > v14) {
            v16 = v0;
            v15 = v17;
        };
        if (v15 >= arg2.gain) {
            v16
        } else {
            0x1::u64::min(arg2.size, arg4)
        }
    }

    fun note(arg0: &mut vector<Found>, arg1: Trip, arg2: u64, arg3: u64) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Found>(arg0)) {
            let v1 = 0x1::vector::borrow_mut<Found>(arg0, v0);
            if (v1.trip == arg1) {
                if (arg3 > v1.gain) {
                    v1.gain = arg3;
                    v1.size = arg2;
                };
                return
            };
            v0 = v0 + 1;
        };
        let v2 = Found{
            trip : arg1,
            size : arg2,
            gain : arg3,
        };
        0x1::vector::push_back<Found>(arg0, v2);
    }

    fun nothing(arg0: Trip) : Plan {
        Plan{
            trip   : arg0,
            size   : 0,
            out    : 0,
            deep   : 0,
            bought : 0,
        }
    }

    public fun plan(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : Plan {
        plan_with_twins(arg0, arg1, arg2, arg3, arg4, arg5, 255, 255)
    }

    public fun plan_with_twins(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : Plan {
        expanded(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 255, 255)
    }

    fun puts(arg0: &Plan, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>) : vector<u64> {
        if (arg0.trip.cross == 255) {
            let v1 = 0x1::vector::empty<u64>();
            let v2 = &mut v1;
            0x1::vector::push_back<u64>(v2, arg0.size);
            0x1::vector::push_back<u64>(v2, arg0.bought);
            v1
        } else {
            let v3 = 0x1::vector::empty<u64>();
            let v4 = &mut v3;
            0x1::vector::push_back<u64>(v4, arg0.size);
            0x1::vector::push_back<u64>(v4, arg0.bought);
            0x1::vector::push_back<u64>(v4, input(arg0, arg1, 2));
            v3
        }
    }

    public(friend) fun renew(arg0: &mut Deal, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: Plan, arg3: u64, arg4: u64) {
        arg0.tries = arg0.tries + 1;
        let v0 = thin(arg0.left, arg0.least) != 0;
        if (arg4 != 0 || arg3 <= arg0.left) {
            let v1 = if (v0) {
                arg4
            } else {
                0
            };
            fall_back(arg0, v1);
            return
        };
        if (!v0 && (0x1::vector::is_empty<Spare>(&arg0.spare) || 0x1::vector::borrow<Spare>(&arg0.spare, 0).left < arg0.left)) {
            let v2 = Spare{
                puts : arg0.puts,
                gave : arg0.gave,
                left : arg0.left,
                plan : arg0.plan,
            };
            let v3 = 0x1::vector::empty<Spare>();
            0x1::vector::push_back<Spare>(&mut v3, v2);
            arg0.spare = v3;
        };
        arg0.puts = puts(&arg2, arg1);
        arg0.gave = unsaid(&arg2);
        arg0.left = arg3;
        arg0.plan = arg2;
    }

    fun room(arg0: &0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve, arg1: bool) : u64 {
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(arg0) == 0 == arg1)
    }

    fun roomier(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: &mut Found, arg3: u64, arg4: u64) {
        let v0 = arg2.trip;
        let v1 = v0.sell == arg3 || v0.sell == arg4;
        let v2 = v0.buy == arg3 || v0.buy == arg4;
        if (v1 == v2) {
            return
        };
        let v3 = if (v1) {
            v0.sell
        } else {
            v0.buy
        };
        let v4 = if (v3 == arg3) {
            arg4
        } else {
            arg3
        };
        if (room(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v4), v2) <= room(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v3), v2)) {
            return
        };
        if (v1) {
            v0.sell = v4;
        } else {
            v0.buy = v4;
        };
        let v5 = gain_of(arg0, arg1, &v0, arg2.size);
        if (v5 + arg2.size / 100000 < arg2.gain) {
            return
        };
        arg2.trip = v0;
        arg2.gain = v5;
    }

    fun scan(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: Trip, arg9: u64) : (Plan, u64, u64) {
        let v0 = Found{
            trip : arg8,
            size : arg3,
            gain : arg9 - arg3,
        };
        let v1 = 0x1::vector::empty<Found>();
        0x1::vector::push_back<Found>(&mut v1, v0);
        let v2 = arg3;
        while (v2 < arg4) {
            v2 = 0x1::u64::min(arg4, v2 * 2);
            let (v3, v4) = best(arg0, arg1, arg2, v2);
            if (v4 <= v2) {
                break
            };
            let v5 = &mut v1;
            note(v5, v3, v2, v4 - v2);
        };
        let v6 = Plan{
            trip   : arg8,
            size   : arg3,
            out    : 0,
            deep   : 0,
            bought : 0,
        };
        let v7 = 0;
        let v8 = 0;
        let v9 = v7;
        let v10 = v6;
        let v11 = 0;
        while (v8 < 0x1::vector::length<Found>(&v1)) {
            v11 = 0x1::u64::max(v11, 0x1::vector::borrow<Found>(&v1, v8).gain);
            v8 = v8 + 1;
        };
        v8 = 0;
        if (v11 < arg5 / 2) {
            return (v6, 0, v11)
        };
        while (v8 < 2 && !0x1::vector::is_empty<Found>(&v1)) {
            let v12 = &mut v1;
            let v13 = take_best(v12);
            if (v13.gain < v11 / 2) {
                break
            };
            if (arg6 != arg7) {
                let v14 = &mut v13;
                roomier(arg0, arg1, v14, arg6, arg7);
            };
            let v15 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v13.trip.buy);
            let v16 = 0x1::u64::min(arg4, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(v15, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v15) == 0));
            v8 = v8 + 1;
            if (v16 < arg3) {
                continue
            };
            let (v17, v18) = settle(arg0, arg1, v13.trip, narrow(arg0, arg1, &v13, arg3, v16), arg3, v16);
            if (v18 > v7) {
                v10 = v17;
                v9 = v18;
            };
        };
        (v10, v9, v11)
    }

    public(friend) fun seek(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) : (Plan, u64, u64) {
        let (v0, v1) = best(arg0, arg1, arg2, arg3);
        if (v1 <= arg3) {
            return (nothing(v0), 0, missed(arg3, v1))
        };
        let (v2, v3, v4) = scan(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v0, v1);
        if (v4 < arg5 / 2) {
            return (v2, 0, told(2, v4))
        };
        if (arg8 != 255 && (v3 == 0 || v3 < arg5)) {
            let v5 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
            let v6 = 0;
            while (v6 < arg8) {
                0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v5, *0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, v6));
                v6 = v6 + 1;
            };
            let v7 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
            let v8 = 0;
            while (v8 < arg9) {
                0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, *0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, v8));
                v8 = v8 + 1;
            };
            let (v9, v10) = best(&v5, &v7, arg2, arg3);
            if (v10 > arg3) {
                let (v11, v12, v13) = scan(&v5, &v7, arg2, arg3, arg4, arg5, arg6, arg7, v9, v10);
                if (v13 < arg5 / 2) {
                    return (v2, 0, told(2, v13))
                };
                if (v12 >= arg5 && v12 > v3) {
                    return (v11, v12, 0)
                };
            };
        };
        (v2, v3, thin(v3, arg5))
    }

    public(friend) fun seek_twice(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : (Plan, u64, u64) {
        let (v0, v1) = best(arg0, arg1, arg2, arg3);
        if (v1 <= arg3) {
            return (nothing(v0), 0, missed(arg3, v1))
        };
        let (v2, v3, v4) = scan(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v0, v1);
        let v5 = v2;
        if (v4 < arg5 / 2) {
            return (v5, 0, told(2, v4))
        };
        if (v3 > 0 && v3 >= arg5) {
            return (v5, v3, 0)
        };
        let v6 = v5.trip;
        let v7 = *arg1;
        let v8 = *arg0;
        let v9 = &mut v8;
        let v10 = &mut v8;
        let v11 = drop_lots(v10, v6.sell) || drop_lots(v9, v6.buy);
        let v12 = v11;
        if (v6.cross != 255) {
            let v13 = &mut v7;
            let v14 = drop_lots(v13, v6.cross) || v11;
            v12 = v14;
        };
        if (!v12) {
            return (v5, v3, told(2, v3))
        };
        let (v15, v16) = best(&v8, &v7, arg2, arg3);
        if (v16 <= arg3) {
            return (v5, v3, told(2, v3))
        };
        let (v17, v18, v19) = scan(&v8, &v7, arg2, arg3, arg4, arg5, arg6, arg7, v15, v16);
        if (v19 < arg5 / 2) {
            return (v17, 0, told(2, v19))
        };
        (v17, v18, thin(0x1::u64::max(v3, v18), arg5))
    }

    fun settle(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: Trip, arg3: u64, arg4: u64, arg5: u64) : (Plan, u64) {
        let (v0, v1, v2, v3) = walk(arg0, arg1, arg2, arg3);
        let v4 = v1;
        let v5 = v0;
        let v6 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.buy);
        let v7 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.sell);
        let v8 = book_between(arg1, &arg2);
        if (v2 == 0 || !v8 && (!0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::is_book(v7) || 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v7) != 0)) {
            return (v0, v1)
        };
        let v9 = if (v8) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::lot_input(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg2.cross), arg2.cross_a2b)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::lot_cost(v7)
        };
        let v10 = 0;
        while (v10 <= 1) {
            let v11 = 0;
            let v12 = v10;
            let v13 = v3;
            let v14 = v2;
            let v15 = v0;
            while (v11 < 3) {
                let v16 = align(v6, v9, &v15, v14, v13, v12);
                let v17 = if (v16 == v15.size) {
                    true
                } else if (v16 < arg4) {
                    true
                } else {
                    v16 > arg5
                };
                if (v17) {
                    break
                };
                let (v18, v19, v20, v21) = walk(arg0, arg1, arg2, v16);
                if (v19 > v1) {
                    v5 = v18;
                    v4 = v19;
                };
                if (v20 == 0) {
                    break
                };
                v15 = v18;
                v14 = v20;
                v13 = v21;
                v12 = 2;
                v11 = v11 + 1;
            };
            v10 = v10 + 1;
        };
        (v5, v4)
    }

    public(friend) fun short(arg0: u64, arg1: u64) : bool {
        arg1 < arg0 && arg0 - arg1 > 2
    }

    public fun size(arg0: &Plan) : u64 {
        arg0.size
    }

    fun sum(arg0: u64, arg1: u64) : u64 {
        (0x1::u128::min((arg0 as u128) + (arg1 as u128), (36028797018963967 as u128)) as u64)
    }

    fun take_best(arg0: &mut vector<Found>) : Found {
        let v0 = 0;
        let v1 = 1;
        while (v1 < 0x1::vector::length<Found>(arg0)) {
            v1 = v1 + 1;
        };
        0x1::vector::swap_remove<Found>(arg0, v0)
    }

    public(friend) fun terms(arg0: &Deal) : (u64, u64, u64) {
        (arg0.start, arg0.most, arg0.least)
    }

    fun thin(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1 || arg0 == 0) {
            told(2, arg0)
        } else {
            0
        }
    }

    public(friend) fun told(arg0: u64, arg1: u64) : u64 {
        arg0 | 0x1::u64::min(arg1, 72057594037927935) << 8
    }

    public(friend) fun tries(arg0: &Deal) : u64 {
        arg0.tries
    }

    public(friend) fun twice(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : Plan {
        let (v0, _, v2) = seek_twice(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        if (v2 != 0) {
            abort v2
        };
        v0
    }

    fun unsaid(arg0: &Plan) : vector<u64> {
        if (arg0.trip.cross == 255) {
            let v1 = 0x1::vector::empty<u64>();
            let v2 = &mut v1;
            0x1::vector::push_back<u64>(v2, 18446744073709551615);
            0x1::vector::push_back<u64>(v2, 18446744073709551615);
            v1
        } else {
            let v3 = 0x1::vector::empty<u64>();
            let v4 = &mut v3;
            0x1::vector::push_back<u64>(v4, 18446744073709551615);
            0x1::vector::push_back<u64>(v4, 18446744073709551615);
            0x1::vector::push_back<u64>(v4, 18446744073709551615);
            v3
        }
    }

    fun walk(arg0: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg1: &vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>, arg2: Trip, arg3: u64) : (Plan, u64, u64, u64) {
        let v0 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.buy);
        let v1 = 0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg0, arg2.sell);
        let (v2, v3, v4) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::fill(v0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(v0) == 0, arg3);
        let (v5, v6, v7) = if (arg2.cross == 255) {
            (v2, 0, 0)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::fill(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(arg1, arg2.cross), arg2.cross_a2b, v2)
        };
        let (v8, v9, v10) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::fill(v1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(v1) == 0, v5);
        let v11 = sum(v8, v3);
        let v12 = sum(sum(v4, v7), v10);
        let v13 = if (v11 > arg3 + v12) {
            v11 - arg3 - v12
        } else {
            0
        };
        let (v14, v15) = if (book_between(arg1, &arg2)) {
            (v2, v6)
        } else {
            (v5, v9)
        };
        let v16 = Plan{
            trip   : arg2,
            size   : arg3,
            out    : v11,
            deep   : v12,
            bought : v2,
        };
        (v16, v13, v14, v15)
    }

    // decompiled from Move bytecode v7
}

