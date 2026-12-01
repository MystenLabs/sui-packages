module 0xa171d9b9a7cec7a306a3df2a1fa5d015317c6cecb5cb6df881e40e8da52f3458::cancel_helper {
    public fun aftermath_version() : u64 {
        2
    }

    public fun cancel_by_client_ids<T0, T1>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: vector<bool>, arg4: vector<u64>, arg5: vector<u64>, arg6: vector<u128>) : vector<u128> {
        let v0 = 0x1::vector::length<bool>(&arg3);
        assert!(0x1::vector::length<u64>(&arg4) == v0 && 0x1::vector::length<u64>(&arg5) == v0, 1);
        assert!(v0 <= 8, 2);
        assert!(0x1::vector::length<u128>(&arg6) <= 128, 3);
        let v1 = find_ours(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(arg0), 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2), &arg3, &arg4, &arg5, &arg6);
        if (!0x1::vector::is_empty<u128>(&v1)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg0, arg1, arg2, &v1);
        };
        v1
    }

    public fun find_by_client_ids<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: u64, arg2: vector<bool>, arg3: vector<u64>, arg4: vector<u64>, arg5: vector<u128>) : vector<u128> {
        let v0 = 0x1::vector::length<bool>(&arg2);
        assert!(0x1::vector::length<u64>(&arg3) == v0 && 0x1::vector::length<u64>(&arg4) == v0, 1);
        find_ours(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(arg0), arg1, &arg2, &arg3, &arg4, &arg5)
    }

    fun find_ours(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: u64, arg2: &vector<bool>, arg3: &vector<u64>, arg4: &vector<u64>, arg5: &vector<u128>) : vector<u128> {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 0x1::vector::length<bool>(arg2)) {
            let (v2, v3) = scan_level(arg0, *0x1::vector::borrow<bool>(arg2, v1), *0x1::vector::borrow<u64>(arg3, v1));
            let v4 = v3;
            let v5 = v2;
            let v6 = 0;
            while (v6 < 0x1::vector::length<u128>(&v5)) {
                if (is_ours(0x1::vector::borrow<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(&v4, v6), arg1, *0x1::vector::borrow<u64>(arg4, v1))) {
                    let v7 = &mut v0;
                    push_unique(v7, *0x1::vector::borrow<u128>(&v5, v6));
                };
                v6 = v6 + 1;
            };
            v1 = v1 + 1;
        };
        let v8 = 0;
        while (v8 < 0x1::vector::length<u128>(arg5)) {
            let v9 = *0x1::vector::borrow<u128>(arg5, v8);
            let v10 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::get_order(arg0, v9);
            if (0x1::option::is_some<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(&v10)) {
                let v11 = 0x1::option::destroy_some<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(v10);
                let v12 = 0;
                while (v12 < 0x1::vector::length<u64>(arg4)) {
                    if (is_ours(&v11, arg1, *0x1::vector::borrow<u64>(arg4, v12))) {
                        let v13 = &mut v0;
                        push_unique(v13, v9);
                        break
                    };
                    v12 = v12 + 1;
                };
            };
            v8 = v8 + 1;
        };
        v0
    }

    fun is_ours(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order, arg1: u64, arg2: u64) : bool {
        let (v0, _, _, _, v4, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::as_parts(arg0);
        v0 == arg1 && v4 == 0x1::option::some<u64>(arg2)
    }

    fun push_unique(arg0: &mut vector<u128>, arg1: u128) {
        if (!0x1::vector::contains<u128>(arg0, &arg1)) {
            0x1::vector::push_back<u128>(arg0, arg1);
        };
    }

    fun scan_level(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: bool, arg2: u64) : (vector<u128>, vector<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>) {
        if (arg1) {
            if (arg2 == 18446744073709551615) {
                return (vector[], 0x1::vector::empty<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>())
            };
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::inspect_orders(arg0, true, arg2, arg2 + 1, 50)
        } else {
            if (arg2 == 0) {
                return (vector[], 0x1::vector::empty<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>())
            };
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::inspect_orders(arg0, false, arg2, arg2 - 1, 50)
        }
    }

    public fun version() : u64 {
        1
    }

    // decompiled from Move bytecode v7
}

