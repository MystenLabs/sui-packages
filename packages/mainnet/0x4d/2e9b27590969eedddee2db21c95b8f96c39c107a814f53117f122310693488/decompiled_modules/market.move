module 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::market {
    struct Exchange<phantom T0> has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        issued: u64,
        open: u64,
        filled: u64,
        volume: u128,
    }

    struct Quote<phantom T0> has store, key {
        id: 0x2::object::UID,
        number: u64,
        maker: address,
        side: u8,
        price: u64,
        span: u64,
        kind: u8,
        units: u64,
        target: address,
        level: u8,
        plot: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>,
        lot: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>,
        funds: 0x2::balance::Balance<T0>,
    }

    struct Listed has copy, drop {
        quote: 0x2::object::ID,
        number: u64,
        side: u8,
        maker: address,
        price: u64,
        kind: u8,
        units: u64,
        target: address,
        span: u64,
    }

    struct Closed has copy, drop {
        quote: 0x2::object::ID,
        number: u64,
        side: u8,
        maker: address,
        price: u64,
        taker: address,
        cancelled: bool,
    }

    fun remove<T0>(arg0: &mut Exchange<T0>, arg1: u64, arg2: bool, arg3: &0x2::tx_context::TxContext) : Quote<T0> {
        assert!(0x2::dynamic_object_field::exists<u64>(&arg0.id, arg1), 44);
        let v0 = 0x2::dynamic_object_field::remove<u64, Quote<T0>>(&mut arg0.id, arg1);
        let v1 = 0x2::tx_context::sender(arg3);
        if (arg2) {
            assert!(v0.maker == v1, 42);
        } else {
            assert!(v0.maker != v1, 43);
            arg0.filled = arg0.filled + 1;
            arg0.volume = arg0.volume + (v0.price as u128);
        };
        arg0.open = arg0.open - 1;
        let v2 = Closed{
            quote     : 0x2::object::id<Quote<T0>>(&v0),
            number    : arg1,
            side      : v0.side,
            maker     : v0.maker,
            price     : v0.price,
            taker     : v1,
            cancelled : arg2,
        };
        0x2::event::emit<Closed>(v2);
        v0
    }

    public fun bid_lot<T0>(arg0: &mut Exchange<T0>, arg1: u8, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg1 > 0) {
            if (arg1 <= 4) {
                arg2 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 46);
        post<T0>(arg0, 4, 0x2::coin::value<T0>(&arg3), 0, arg1, arg2, @0x0, 0, 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(), 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(), 0x2::coin::into_balance<T0>(arg3), arg4);
    }

    public fun bid_plot<T0>(arg0: &mut Exchange<T0>, arg1: address, arg2: u8, arg3: u8, arg4: 0x2::coin::Coin<T0>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg1 != @0x0) {
            if (arg2 <= 4) {
                if (arg3 <= 5) {
                    arg2 == 0 == arg3 == 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 46);
        post<T0>(arg0, 3, 0x2::coin::value<T0>(&arg4), 0, arg2, 0, arg1, arg3, 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(), 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(), 0x2::coin::into_balance<T0>(arg4), arg5);
    }

    public fun buy<T0>(arg0: &mut Exchange<T0>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = remove<T0>(arg0, arg1, false, arg4);
        let v1 = if (v0.side == 0) {
            true
        } else if (v0.side == 1) {
            true
        } else {
            v0.side == 2
        };
        assert!(v1, 41);
        assert!(v0.price == 0x2::coin::value<T0>(&arg2), 40);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg2, v0.maker);
        if (v0.side == 2) {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::rent(0x1::option::extract<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&mut v0.plot), v0.span, v0.maker, 0x2::tx_context::sender(arg4), arg3, arg4);
        };
        let v2 = 0x2::tx_context::sender(arg4);
        distribute<T0>(v0, v2, arg4);
    }

    public fun cancel<T0>(arg0: &mut Exchange<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = remove<T0>(arg0, arg1, true, arg2);
        let v1 = 0x2::tx_context::sender(arg2);
        distribute<T0>(v0, v1, arg2);
    }

    fun distribute<T0>(arg0: Quote<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let Quote {
            id     : v0,
            number : _,
            maker  : _,
            side   : _,
            price  : _,
            span   : _,
            kind   : _,
            units  : _,
            target : _,
            level  : _,
            plot   : v10,
            lot    : v11,
            funds  : v12,
        } = arg0;
        let v13 = v12;
        let v14 = v11;
        let v15 = v10;
        0x2::object::delete(v0);
        if (0x1::option::is_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&v15)) {
            0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(0x1::option::destroy_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(v15), arg1);
        } else {
            0x1::option::destroy_none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(v15);
        };
        if (0x1::option::is_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&v14)) {
            0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(0x1::option::destroy_some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v14), arg1);
        } else {
            0x1::option::destroy_none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v14);
        };
        if (0x2::balance::value<T0>(&v13) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v13, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(v13);
        };
    }

    public fun fill_lot<T0>(arg0: &mut Exchange<T0>, arg1: u64, arg2: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = remove<T0>(arg0, arg1, false, arg3);
        assert!(v0.side == 4, 41);
        let v1 = if (0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg2) == arg0.city) {
            if (v0.kind == 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg2)) {
                v0.units == 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 46);
        0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(arg2, v0.maker);
        let v2 = 0x2::tx_context::sender(arg3);
        distribute<T0>(v0, v2, arg3);
    }

    public fun fill_plot<T0>(arg0: &mut Exchange<T0>, arg1: u64, arg2: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = remove<T0>(arg0, arg1, false, arg4);
        assert!(v0.side == 3, 41);
        let v1 = if (0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::plot_city(&arg2) == arg0.city) {
            if (v0.target == 0x2::object::id_address<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&arg2)) {
                if (v0.kind == 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::kind(&arg2)) {
                    0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&arg2) >= v0.level
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 46);
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::cursor(&arg2) <= 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg3), 47);
        0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(arg2, v0.maker);
        let v2 = 0x2::tx_context::sender(arg4);
        distribute<T0>(v0, v2, arg4);
    }

    public(friend) fun launch<T0>(arg0: 0x2::object::ID, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Exchange<T0>{
            id     : 0x2::object::new(arg1),
            city   : arg0,
            issued : 0,
            open   : 0,
            filled : 0,
            volume : 0,
        };
        0x2::transfer::share_object<Exchange<T0>>(v0);
    }

    public fun list_lease<T0>(arg0: &mut Exchange<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::plot_city(&arg1) == arg0.city, 45);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::can_rent(&arg1, arg3, arg4);
        post<T0>(arg0, 2, arg2, arg3, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::kind(&arg1), 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::output(&arg1) * arg3, 0x2::object::id_address<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&arg1), 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&arg1), 0x1::option::some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(arg1), 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(), 0x2::balance::zero<T0>(), arg5);
    }

    public fun list_lot<T0>(arg0: &mut Exchange<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg1) == arg0.city, 45);
        post<T0>(arg0, 1, arg2, 0, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg1), 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg1), 0x2::object::id_address<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg1), 0, 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(), 0x1::option::some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(arg1), 0x2::balance::zero<T0>(), arg3);
    }

    public fun list_plot<T0>(arg0: &mut Exchange<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::plot_city(&arg1) == arg0.city, 45);
        post<T0>(arg0, 0, arg2, 0, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::kind(&arg1), 0, 0x2::object::id_address<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&arg1), 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&arg1), 0x1::option::some<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(arg1), 0x1::option::none<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(), 0x2::balance::zero<T0>(), arg3);
    }

    fun post<T0>(arg0: &mut Exchange<T0>, arg1: u8, arg2: u64, arg3: u64, arg4: u8, arg5: u64, arg6: address, arg7: u8, arg8: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>, arg9: 0x1::option::Option<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>, arg10: 0x2::balance::Balance<T0>, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 40);
        arg0.issued = arg0.issued + 1;
        arg0.open = arg0.open + 1;
        let v0 = arg0.issued;
        let v1 = 0x2::tx_context::sender(arg11);
        let v2 = Quote<T0>{
            id     : 0x2::object::new(arg11),
            number : v0,
            maker  : v1,
            side   : arg1,
            price  : arg2,
            span   : arg3,
            kind   : arg4,
            units  : arg5,
            target : arg6,
            level  : arg7,
            plot   : arg8,
            lot    : arg9,
            funds  : arg10,
        };
        let v3 = Listed{
            quote  : 0x2::object::id<Quote<T0>>(&v2),
            number : v0,
            side   : arg1,
            maker  : v1,
            price  : arg2,
            kind   : arg4,
            units  : arg5,
            target : arg6,
            span   : arg3,
        };
        0x2::event::emit<Listed>(v3);
        0x2::dynamic_object_field::add<u64, Quote<T0>>(&mut arg0.id, v0, v2);
    }

    public fun totals<T0>(arg0: &Exchange<T0>) : (u64, u64, u128) {
        (arg0.open, arg0.filled, arg0.volume)
    }

    // decompiled from Move bytecode v7
}

