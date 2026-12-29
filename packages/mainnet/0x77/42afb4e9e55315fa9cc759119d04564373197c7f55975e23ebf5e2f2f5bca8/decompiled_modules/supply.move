module 0x7742afb4e9e55315fa9cc759119d04564373197c7f55975e23ebf5e2f2f5bca8::supply {
    struct Genesis has key {
        id: 0x2::object::UID,
    }

    struct Board<phantom T0> has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        issued: u64,
        open: u64,
        fills: u64,
        volume: u128,
        donated: u128,
    }

    struct Order<phantom T0> has store, key {
        id: 0x2::object::UID,
        number: u64,
        maker: address,
        bid: bool,
        kind: u8,
        size: u64,
        left: u64,
        minimum: u64,
        first: u64,
        last: u64,
        start: u64,
        ramp: u64,
        until: u64,
        grants: bool,
        lot: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>,
        funds: 0x2::balance::Balance<T0>,
    }

    struct Activated has copy, drop {
        board: 0x2::object::ID,
        city: 0x2::object::ID,
    }

    struct Opened has copy, drop {
        order: 0x2::object::ID,
        number: u64,
        maker: address,
        bid: bool,
        kind: u8,
        size: u64,
        minimum: u64,
        first: u64,
        last: u64,
        start: u64,
        ramp: u64,
        until: u64,
        grants: bool,
        lot: address,
    }

    struct Filled has copy, drop {
        ask: u64,
        bid: u64,
        seller: address,
        buyer: address,
        caller: address,
        lot: 0x2::object::ID,
        kind: u8,
        units: u64,
        unit_price: u64,
        paid: u64,
        grants: bool,
        turn: u64,
    }

    struct Returned has copy, drop {
        number: u64,
        maker: address,
        caller: address,
        left: u64,
        refund: u64,
        expired: bool,
    }

    public fun activate<T0>(arg0: Genesis, arg1: &0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let Genesis { id: v0 } = arg0;
        0x2::object::delete(v0);
        let v1 = Board<T0>{
            id      : 0x2::object::new(arg2),
            city    : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1),
            issued  : 0,
            open    : 0,
            fills   : 0,
            volume  : 0,
            donated : 0,
        };
        let v2 = Activated{
            board : 0x2::object::id<Board<T0>>(&v1),
            city  : v1.city,
        };
        0x2::event::emit<Activated>(v2);
        0x2::transfer::share_object<Board<T0>>(v1);
    }

    public fun ask<T0>(arg0: &mut Board<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: bool, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg1) == arg0.city, 1);
        cash(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg1), arg3);
        post<T0>(arg0, false, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg1), 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg1), arg2, arg3, arg4, arg5, arg6, arg7, 0x1::option::some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(arg1), 0x2::balance::zero<T0>(), arg8, arg9);
    }

    fun at<T0>(arg0: &Order<T0>, arg1: u64) : u64 {
        assert!(arg0.start <= arg1 && arg1 < arg0.until, 5);
        let v0 = arg1 - arg0.start;
        if (v0 >= arg0.ramp) {
            return arg0.last
        };
        let v1 = if (arg0.bid) {
            arg0.last - arg0.first
        } else {
            arg0.first - arg0.last
        };
        if (arg0.bid) {
            arg0.first + (((v1 as u128) * (v0 as u128) / (arg0.ramp as u128)) as u64)
        } else {
            arg0.first - (((v1 as u128) * (v0 as u128) / (arg0.ramp as u128)) as u64)
        }
    }

    public fun bid<T0>(arg0: &mut Board<T0>, arg1: u8, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: 0x2::coin::Coin<T0>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T0>(&arg8) == cash(arg2, arg5), 11);
        post<T0>(arg0, true, arg1, arg2, arg3, arg4, arg5, arg6, arg7, false, 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(), 0x2::coin::into_balance<T0>(arg8), arg9, arg10);
    }

    public fun buy<T0>(arg0: &mut Board<T0>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: u64, arg3: u64, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1), 1);
        let v0 = take<T0>(arg0, arg2);
        validate<T0>(&v0, false, arg3);
        let v1 = at<T0>(&v0, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg5));
        let v2 = cash(arg3, v1);
        let v3 = 0x2::coin::into_balance<T0>(arg4);
        assert!(0x2::balance::value<T0>(&v3) >= v2, 4);
        let v4 = &mut v0;
        let v5 = pull_lot<T0>(v4, arg3, arg6);
        pay_seller<T0>(&v0, arg1, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v3, v2), arg6), arg5, arg6);
        let v6 = 0x2::tx_context::sender(arg6);
        refund<T0>(v3, v6, arg6);
        settle<T0>(arg0, arg2, 0, v0.maker, 0x2::tx_context::sender(arg6), v5, v1, v2, v0.grants, arg5, arg6);
        finish<T0>(arg0, v0, arg3, arg6);
    }

    fun cash(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) * (arg1 as u128);
        assert!(v0 <= 18446744073709551615, 10);
        (v0 as u64)
    }

    public fun close<T0>(arg0: &mut Board<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = take<T0>(arg0, arg1);
        let v1 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg2) >= v0.until;
        assert!(v1 || 0x2::tx_context::sender(arg3) == v0.maker, 9);
        let v2 = Returned{
            number  : arg1,
            maker   : v0.maker,
            caller  : 0x2::tx_context::sender(arg3),
            left    : v0.left,
            refund  : 0x2::balance::value<T0>(&v0.funds),
            expired : v1,
        };
        0x2::event::emit<Returned>(v2);
        arg0.open = arg0.open - 1;
        dispose<T0>(v0, arg3);
    }

    public fun cross<T0>(arg0: &mut Board<T0>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1), 1);
        let v0 = take<T0>(arg0, arg2);
        let v1 = take<T0>(arg0, arg3);
        let v2 = 0x1::u64::min(v0.left, v1.left);
        validate<T0>(&v0, false, v2);
        validate<T0>(&v1, true, v2);
        assert!(v0.kind == v1.kind, 2);
        let v3 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg4);
        let v4 = at<T0>(&v1, v3);
        let v5 = at<T0>(&v0, v3);
        assert!(v4 >= v5, 12);
        let v6 = v5 + (v4 - v5) / 2;
        let v7 = &mut v0;
        let v8 = pull_lot<T0>(v7, v2, arg5);
        let v9 = &mut v1;
        let v10 = pull_funds<T0>(v9, v2, v6, arg5);
        pay_seller<T0>(&v0, arg1, v10, arg4, arg5);
        settle<T0>(arg0, arg2, arg3, v0.maker, v1.maker, v8, v6, cash(v2, v6), v0.grants, arg4, arg5);
        finish<T0>(arg0, v0, v2, arg5);
        finish<T0>(arg0, v1, v2, arg5);
    }

    fun dispose<T0>(arg0: Order<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let Order {
            id      : v0,
            number  : _,
            maker   : v2,
            bid     : _,
            kind    : _,
            size    : _,
            left    : _,
            minimum : _,
            first   : _,
            last    : _,
            start   : _,
            ramp    : _,
            until   : _,
            grants  : _,
            lot     : v14,
            funds   : v15,
        } = arg0;
        let v16 = v14;
        0x2::object::delete(v0);
        if (0x1::option::is_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&v16)) {
            0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(0x1::option::destroy_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v16), v2);
        } else {
            0x1::option::destroy_none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v16);
        };
        refund<T0>(v15, v2, arg1);
    }

    fun finish<T0>(arg0: &mut Board<T0>, arg1: Order<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        arg1.left = arg1.left - arg2;
        if (arg1.bid) {
            assert!(0x1::option::is_none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg1.lot) && 0x2::balance::value<T0>(&arg1.funds) == cash(arg1.left, arg1.last), 11);
        } else {
            assert!(0x2::balance::value<T0>(&arg1.funds) == 0, 11);
            if (arg1.left == 0) {
                assert!(0x1::option::is_none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg1.lot), 11);
            } else {
                assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(0x1::option::borrow<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg1.lot)) == arg1.left, 11);
            };
        };
        if (arg1.left == 0) {
            arg0.open = arg0.open - 1;
            dispose<T0>(arg1, arg3);
        } else {
            0x2::dynamic_object_field::add<u64, Order<T0>>(&mut arg0.id, arg1.number, arg1);
        };
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Genesis{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<Genesis>(v0, 0x2::tx_context::sender(arg0));
    }

    fun pay_seller<T0>(arg0: &Order<T0>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        if (arg0.grants) {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::sponsor<T0, T0>(arg1, 0x2::clock::timestamp_ms(arg3) / 86400000, arg2, arg3, arg4);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg2, arg0.maker);
        };
    }

    fun post<T0>(arg0: &mut Board<T0>, arg1: bool, arg2: u8, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: bool, arg10: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>, arg11: 0x2::balance::Balance<T0>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg12);
        assert!(arg2 > 0 && arg2 <= 4, 2);
        let v1 = if (arg3 > 0) {
            if (arg4 > 0) {
                arg4 <= arg3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 3);
        let v2 = if (arg5 > 0) {
            if (arg6 > 0) {
                arg1 && arg5 <= arg6 || arg6 <= arg5
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 4);
        assert!(arg5 == arg6 == arg7 == 0, 5);
        assert!(arg8 > arg7 && (v0 as u128) + (arg8 as u128) <= 18446744073709551615, 5);
        let v3 = v0 + arg8;
        let v4 = 0x2::tx_context::sender(arg13);
        let v5 = arg0.issued + 1;
        let v6 = if (arg1) {
            @0x0
        } else {
            0x2::object::id_address<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(0x1::option::borrow<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg10))
        };
        let v7 = Order<T0>{
            id      : 0x2::object::new(arg13),
            number  : v5,
            maker   : v4,
            bid     : arg1,
            kind    : arg2,
            size    : arg3,
            left    : arg3,
            minimum : arg4,
            first   : arg5,
            last    : arg6,
            start   : v0,
            ramp    : arg7,
            until   : v3,
            grants  : arg9,
            lot     : arg10,
            funds   : arg11,
        };
        let v8 = Opened{
            order   : 0x2::object::id<Order<T0>>(&v7),
            number  : v5,
            maker   : v4,
            bid     : arg1,
            kind    : arg2,
            size    : arg3,
            minimum : arg4,
            first   : arg5,
            last    : arg6,
            start   : v0,
            ramp    : arg7,
            until   : v3,
            grants  : arg9,
            lot     : v6,
        };
        0x2::event::emit<Opened>(v8);
        arg0.issued = v5;
        arg0.open = arg0.open + 1;
        0x2::dynamic_object_field::add<u64, Order<T0>>(&mut arg0.id, v5, v7);
    }

    fun pull_funds<T0>(arg0: &mut Order<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg2 <= arg0.last, 4);
        let v0 = 0x2::balance::split<T0>(&mut arg0.funds, cash(arg1, arg0.last));
        let v1 = 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v0, cash(arg1, arg2)), arg3);
        refund<T0>(v0, arg0.maker, arg3);
        v1
    }

    fun pull_lot<T0>(arg0: &mut Order<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot {
        if (arg1 == arg0.left) {
            0x1::option::extract<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.lot)
        } else {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::split(0x1::option::borrow_mut<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.lot), arg1, arg2)
        }
    }

    fun refund<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun sell<T0>(arg0: &mut Board<T0>, arg1: u64, arg2: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = take<T0>(arg0, arg1);
        let v1 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg2);
        validate<T0>(&v0, true, v1);
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg2) == arg0.city && 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg2) == v0.kind, 2);
        let v2 = at<T0>(&v0, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg4));
        let v3 = cash(v1, v2);
        assert!(arg3 > 0 && v3 >= arg3, 4);
        let v4 = &mut v0;
        let v5 = pull_funds<T0>(v4, v1, v2, arg5);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v5, 0x2::tx_context::sender(arg5));
        settle<T0>(arg0, 0, arg1, 0x2::tx_context::sender(arg5), v0.maker, arg2, v2, v3, false, arg4, arg5);
        finish<T0>(arg0, v0, v1, arg5);
    }

    fun settle<T0>(arg0: &mut Board<T0>, arg1: u64, arg2: u64, arg3: address, arg4: address, arg5: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg6: u64, arg7: u64, arg8: bool, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert!(arg3 != arg4, 8);
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg5) == arg0.city && cash(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg5), arg6) == arg7, 11);
        arg0.volume = arg0.volume + (arg7 as u128);
        arg0.fills = arg0.fills + 1;
        if (arg8) {
            arg0.donated = arg0.donated + (arg7 as u128);
        };
        let v0 = Filled{
            ask        : arg1,
            bid        : arg2,
            seller     : arg3,
            buyer      : arg4,
            caller     : 0x2::tx_context::sender(arg10),
            lot        : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg5),
            kind       : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg5),
            units      : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg5),
            unit_price : arg6,
            paid       : arg7,
            grants     : arg8,
            turn       : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg9),
        };
        0x2::event::emit<Filled>(v0);
        0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(arg5, arg4);
    }

    public fun stats<T0>(arg0: &Board<T0>) : (u64, u64, u128, u128) {
        (arg0.open, arg0.fills, arg0.volume, arg0.donated)
    }

    fun take<T0>(arg0: &mut Board<T0>, arg1: u64) : Order<T0> {
        assert!(0x2::dynamic_object_field::exists<u64>(&arg0.id, arg1), 6);
        0x2::dynamic_object_field::remove<u64, Order<T0>>(&mut arg0.id, arg1)
    }

    fun validate<T0>(arg0: &Order<T0>, arg1: bool, arg2: u64) {
        assert!(arg0.bid == arg1, 7);
        let v0 = if (arg2 > 0) {
            if (arg2 <= arg0.left) {
                arg2 >= arg0.minimum || arg2 == arg0.left
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
    }

    // decompiled from Move bytecode v7
}

