module 0x60fb90e4340828fee2ef99b6b0c79a968e81dd34861220f3a43ff351cb7a7adb::scan_cancel {
    struct ScanResult has copy, drop {
        account_id: u64,
        client_order_id: u64,
        is_ask: bool,
        price: u64,
        found: bool,
        order_id: u128,
        level_full: bool,
    }

    struct ScanCancelSummary has copy, drop {
        account_id: u64,
        requested: u64,
        found: u64,
        canceled: u64,
    }

    public fun cancel_by_client<T0, T1>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: vector<bool>, arg4: vector<u64>, arg5: vector<u64>) : vector<bool> {
        let v0 = 0x1::vector::length<u64>(&arg5);
        assert!(0x1::vector::length<bool>(&arg3) == v0 && 0x1::vector::length<u64>(&arg4) == v0, 1);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2);
        let v2 = vector[];
        let v3 = vector[];
        let v4 = 0;
        let v5 = 0;
        let v6 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(arg0);
        while (v5 < v0) {
            let (v7, v8) = find_at_level(v6, v1, *0x1::vector::borrow<bool>(&arg3, v5), *0x1::vector::borrow<u64>(&arg4, v5), *0x1::vector::borrow<u64>(&arg5, v5));
            let v9 = v7;
            let v10 = 0x1::option::is_some<u128>(&v9);
            let v11 = if (v10) {
                *0x1::option::borrow<u128>(&v9)
            } else {
                0
            };
            let v12 = v11;
            let v13 = ScanResult{
                account_id      : v1,
                client_order_id : *0x1::vector::borrow<u64>(&arg5, v5),
                is_ask          : *0x1::vector::borrow<bool>(&arg3, v5),
                price           : *0x1::vector::borrow<u64>(&arg4, v5),
                found           : v10,
                order_id        : v12,
                level_full      : v8,
            };
            0x2::event::emit<ScanResult>(v13);
            if (v10) {
                let (v14, v15) = 0x1::vector::index_of<u128>(&v2, &v12);
                if (v14) {
                    0x1::vector::push_back<u64>(&mut v3, v15);
                } else {
                    0x1::vector::push_back<u64>(&mut v3, 0x1::vector::length<u128>(&v2));
                    0x1::vector::push_back<u128>(&mut v2, v12);
                };
                v4 = v4 + 1;
            } else {
                0x1::vector::push_back<u64>(&mut v3, 18446744073709551615);
            };
            v5 = v5 + 1;
        };
        let v16 = if (0x1::vector::is_empty<u128>(&v2)) {
            vector[]
        } else {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg0, arg1, arg2, &v2)
        };
        let v17 = v16;
        let v18 = vector[];
        let v19 = 0;
        v5 = 0;
        while (v5 < v0) {
            let v20 = *0x1::vector::borrow<u64>(&v3, v5);
            let v21 = v20 != 18446744073709551615 && *0x1::vector::borrow<bool>(&v17, v20);
            if (v21) {
                v19 = v19 + 1;
            };
            0x1::vector::push_back<bool>(&mut v18, v21);
            v5 = v5 + 1;
        };
        let v22 = ScanCancelSummary{
            account_id : v1,
            requested  : v0,
            found      : v4,
            canceled   : v19,
        };
        0x2::event::emit<ScanCancelSummary>(v22);
        v18
    }

    public fun find_at_level(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: u64, arg2: bool, arg3: u64, arg4: u64) : (0x1::option::Option<u128>, bool) {
        let (v0, v1) = level_band(arg2, arg3);
        let (v2, v3) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::inspect_orders(arg0, arg2, v0, v1, 50);
        let v4 = v3;
        let v5 = v2;
        let v6 = match_index(&v4, arg1, arg4);
        if (0x1::option::is_some<u64>(&v6)) {
            (0x1::option::some<u128>(*0x1::vector::borrow<u128>(&v5, 0x1::option::destroy_some<u64>(v6))), false)
        } else {
            (0x1::option::none<u128>(), 0x1::vector::length<u128>(&v5) >= 50)
        }
    }

    public fun level_band(arg0: bool, arg1: u64) : (u64, u64) {
        let v0 = if (arg0) {
            assert!(arg1 < 18446744073709551615, 2);
            arg1 + 1
        } else {
            assert!(arg1 > 0, 2);
            arg1 - 1
        };
        (arg1, v0)
    }

    public fun match_index(arg0: &vector<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>, arg1: u64, arg2: u64) : 0x1::option::Option<u64> {
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(arg0)) {
            let (v1, _, _, _, v5, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::as_parts(0x1::vector::borrow<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(arg0, v0));
            if (v1 == arg1 && v5 == 0x1::option::some<u64>(arg2)) {
                return 0x1::option::some<u64>(v0)
            };
            v0 = v0 + 1;
        };
        0x1::option::none<u64>()
    }

    // decompiled from Move bytecode v7
}

