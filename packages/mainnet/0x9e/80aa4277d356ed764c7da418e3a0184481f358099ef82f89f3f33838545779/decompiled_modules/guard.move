module 0x9e80aa4277d356ed764c7da418e3a0184481f358099ef82f89f3f33838545779::guard {
    struct Guard has key {
        id: 0x2::object::UID,
        version: u64,
        owner: address,
        account_id: u64,
        tombstones: 0x2::table::Table<u64, u64>,
        ring: 0x2::table::Table<u64, Slot>,
        head: u64,
        tail: u64,
    }

    struct Slot has copy, drop, store {
        client_order_id: u64,
        expires_ms: u64,
    }

    struct GuardCreated has copy, drop {
        guard: 0x2::object::ID,
        owner: address,
        account_id: u64,
    }

    struct PlaceSkipped has copy, drop {
        account_id: u64,
        client_order_id: u64,
    }

    struct PlaceExpired has copy, drop {
        account_id: u64,
        client_order_id: u64,
        not_after_ms: u64,
        now_ms: u64,
    }

    struct Tombstoned has copy, drop {
        account_id: u64,
        client_order_id: u64,
        expires_ms: u64,
    }

    struct ScanResult has copy, drop {
        account_id: u64,
        client_order_id: u64,
        is_ask: bool,
        price: u64,
        found: bool,
        order_id: u128,
        level_full: bool,
    }

    fun new(arg0: u64, arg1: &mut 0x2::tx_context::TxContext) : Guard {
        Guard{
            id         : 0x2::object::new(arg1),
            version    : 1,
            owner      : 0x2::tx_context::sender(arg1),
            account_id : arg0,
            tombstones : 0x2::table::new<u64, u64>(arg1),
            ring       : 0x2::table::new<u64, Slot>(arg1),
            head       : 0,
            tail       : 0,
        }
    }

    public fun account_id(arg0: &Guard) : u64 {
        arg0.account_id
    }

    public fun cancel<T0, T1>(arg0: &mut Guard, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: vector<bool>, arg5: vector<u64>, arg6: vector<u64>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) : vector<bool> {
        check_cancel(arg0, 0x2::tx_context::sender(arg8), 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg3), &arg4, &arg5, &arg6);
        let v0 = 0x1::vector::length<u64>(&arg6);
        let v1 = 0x2::clock::timestamp_ms(arg7);
        prune(arg0, v1, 32 + v0);
        let v2 = 0;
        while (v2 < v0) {
            tombstone(arg0, *0x1::vector::borrow<u64>(&arg6, v2), v1);
            v2 = v2 + 1;
        };
        cancel_by_client<T0, T1>(arg1, arg2, arg3, &arg4, &arg5, &arg6)
    }

    fun cancel_by_client<T0, T1>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &vector<bool>, arg4: &vector<u64>, arg5: &vector<u64>) : vector<bool> {
        let v0 = 0x1::vector::length<u64>(arg5);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2);
        let v2 = vector[];
        let v3 = vector[];
        let v4 = 0;
        let v5 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(arg0);
        while (v4 < v0) {
            let (v6, v7) = find_at_level(v5, v1, *0x1::vector::borrow<bool>(arg3, v4), *0x1::vector::borrow<u64>(arg4, v4), *0x1::vector::borrow<u64>(arg5, v4));
            let v8 = v6;
            let v9 = 0x1::option::is_some<u128>(&v8);
            let v10 = if (v9) {
                *0x1::option::borrow<u128>(&v8)
            } else {
                0
            };
            let v11 = v10;
            let v12 = ScanResult{
                account_id      : v1,
                client_order_id : *0x1::vector::borrow<u64>(arg5, v4),
                is_ask          : *0x1::vector::borrow<bool>(arg3, v4),
                price           : *0x1::vector::borrow<u64>(arg4, v4),
                found           : v9,
                order_id        : v11,
                level_full      : v7,
            };
            0x2::event::emit<ScanResult>(v12);
            if (v9) {
                let (v13, v14) = 0x1::vector::index_of<u128>(&v2, &v11);
                if (v13) {
                    0x1::vector::push_back<u64>(&mut v3, v14);
                } else {
                    0x1::vector::push_back<u64>(&mut v3, 0x1::vector::length<u128>(&v2));
                    0x1::vector::push_back<u128>(&mut v2, v11);
                };
            } else {
                0x1::vector::push_back<u64>(&mut v3, 18446744073709551615);
            };
            v4 = v4 + 1;
        };
        let v15 = if (0x1::vector::is_empty<u128>(&v2)) {
            vector[]
        } else {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg0, arg1, arg2, &v2)
        };
        let v16 = v15;
        let v17 = vector[];
        v4 = 0;
        while (v4 < v0) {
            let v18 = *0x1::vector::borrow<u64>(&v3, v4);
            let v19 = v18 != 18446744073709551615 && *0x1::vector::borrow<bool>(&v16, v18);
            0x1::vector::push_back<bool>(&mut v17, v19);
            v4 = v4 + 1;
        };
        v17
    }

    fun check_cancel(arg0: &Guard, arg1: address, arg2: u64, arg3: &vector<bool>, arg4: &vector<u64>, arg5: &vector<u64>) {
        assert!(arg0.version == 1, 6);
        assert!(arg1 == arg0.owner, 1);
        assert!(arg2 == arg0.account_id, 2);
        let v0 = 0x1::vector::length<u64>(arg5);
        assert!(0x1::vector::length<bool>(arg3) == v0 && 0x1::vector::length<u64>(arg4) == v0, 3);
        assert!(v0 <= 64, 4);
    }

    public fun create<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = new(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg0), arg1);
        let v1 = GuardCreated{
            guard      : 0x2::object::id<Guard>(&v0),
            owner      : v0.owner,
            account_id : v0.account_id,
        };
        0x2::event::emit<GuardCreated>(v1);
        0x2::transfer::share_object<Guard>(v0);
    }

    fun find_at_level(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: u64, arg2: bool, arg3: u64, arg4: u64) : (0x1::option::Option<u128>, bool) {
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

    public fun is_tombstoned(arg0: &Guard, arg1: u64, arg2: u64) : bool {
        0x2::table::contains<u64, u64>(&arg0.tombstones, arg1) && *0x2::table::borrow<u64, u64>(&arg0.tombstones, arg1) > arg2
    }

    fun level_band(arg0: bool, arg1: u64) : (u64, u64) {
        let v0 = if (arg0) {
            assert!(arg1 < 18446744073709551615, 5);
            arg1 + 1
        } else {
            assert!(arg1 > 0, 5);
            arg1 - 1
        };
        (arg1, v0)
    }

    fun match_index(arg0: &vector<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>, arg1: u64, arg2: u64) : 0x1::option::Option<u64> {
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

    public fun owner(arg0: &Guard) : address {
        arg0.owner
    }

    public fun place<T0>(arg0: &Guard, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::SessionHotPotato<T0>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: bool, arg8: 0x1::option::Option<u64>, arg9: u64, arg10: &0x2::clock::Clock) : 0x1::option::Option<u128> {
        assert!(arg0.version == 1, 6);
        assert!(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::account_id<T0>(arg1) == arg0.account_id, 2);
        let v0 = 0x2::clock::timestamp_ms(arg10);
        let v1 = place_decision(arg0, arg6, v0, arg9);
        if (v1 == 2) {
            let v2 = PlaceExpired{
                account_id      : arg0.account_id,
                client_order_id : arg6,
                not_after_ms    : arg9,
                now_ms          : v0,
            };
            0x2::event::emit<PlaceExpired>(v2);
            return 0x1::option::none<u128>()
        };
        if (v1 == 1) {
            let v3 = PlaceSkipped{
                account_id      : arg0.account_id,
                client_order_id : arg6,
            };
            0x2::event::emit<PlaceSkipped>(v3);
            return 0x1::option::none<u128>()
        };
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(arg1, arg2, arg3, arg4, arg5, 0x1::option::some<u64>(arg6), arg7, arg8)
    }

    public fun place_decision(arg0: &Guard, arg1: u64, arg2: u64, arg3: u64) : u8 {
        if (arg2 > arg3 || arg3 - arg2 > 10000) {
            2
        } else if (is_tombstoned(arg0, arg1, arg2)) {
            1
        } else {
            0
        }
    }

    fun prune(arg0: &mut Guard, arg1: u64, arg2: u64) {
        let v0 = 0;
        while (v0 < arg2 && arg0.head < arg0.tail) {
            let Slot {
                client_order_id : v1,
                expires_ms      : v2,
            } = *0x2::table::borrow<u64, Slot>(&arg0.ring, arg0.head);
            if (v2 > arg1) {
                break
            };
            0x2::table::remove<u64, Slot>(&mut arg0.ring, arg0.head);
            arg0.head = arg0.head + 1;
            if (0x2::table::contains<u64, u64>(&arg0.tombstones, v1) && *0x2::table::borrow<u64, u64>(&arg0.tombstones, v1) == v2) {
                0x2::table::remove<u64, u64>(&mut arg0.tombstones, v1);
            };
            v0 = v0 + 1;
        };
    }

    fun tombstone(arg0: &mut Guard, arg1: u64, arg2: u64) {
        let v0 = arg2 + 30000;
        if (0x2::table::contains<u64, u64>(&arg0.tombstones, arg1)) {
            *0x2::table::borrow_mut<u64, u64>(&mut arg0.tombstones, arg1) = v0;
        } else {
            0x2::table::add<u64, u64>(&mut arg0.tombstones, arg1, v0);
        };
        let v1 = Slot{
            client_order_id : arg1,
            expires_ms      : v0,
        };
        0x2::table::add<u64, Slot>(&mut arg0.ring, arg0.tail, v1);
        arg0.tail = arg0.tail + 1;
        let v2 = Tombstoned{
            account_id      : arg0.account_id,
            client_order_id : arg1,
            expires_ms      : v0,
        };
        0x2::event::emit<Tombstoned>(v2);
    }

    public fun tombstone_count(arg0: &Guard) : u64 {
        0x2::table::length<u64, u64>(&arg0.tombstones)
    }

    // decompiled from Move bytecode v7
}

