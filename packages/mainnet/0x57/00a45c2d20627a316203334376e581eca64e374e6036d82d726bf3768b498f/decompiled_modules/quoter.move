module 0x5700a45c2d20627a316203334376e581eca64e374e6036d82d726bf3768b498f::quoter {
    struct Book has key {
        id: 0x2::object::UID,
        owner: address,
        account: 0x2::object::ID,
        market: 0x2::object::ID,
        sequence: u64,
        ids: vector<u128>,
    }

    fun advance(arg0: &mut Book, arg1: address, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64) : vector<u128> {
        assert!(arg1 == arg0.owner, 1);
        assert!(arg2 == arg0.account && arg3 == arg0.market, 2);
        assert!(arg4 > arg0.sequence, 3);
        arg0.sequence = arg4;
        arg0.ids = vector[];
        arg0.ids
    }

    public fun cancel_all<T0, T1>(arg0: &mut Book, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        let v0 = advance(arg0, 0x2::tx_context::sender(arg5), 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg3), 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg1), arg4);
        if (0x1::vector::is_empty<u128>(&v0)) {
            return
        };
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg1, arg2, arg3, &v0);
        assert!(0x1::vector::length<bool>(&v1) == 0x1::vector::length<u128>(&v0), 4);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u128>(&v0)) {
            if (!*0x1::vector::borrow<bool>(&v1, v2)) {
                let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::get_order(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(arg1), *0x1::vector::borrow<u128>(&v0, v2));
                assert!(0x1::option::is_none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(&v3), 4);
            };
            v2 = v2 + 1;
        };
    }

    public fun create<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        0x2::transfer::share_object<Book>(new_book(v0, 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg1), 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0), arg2));
    }

    fun new_book(arg0: address, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) : Book {
        Book{
            id       : 0x2::object::new(arg3),
            owner    : arg0,
            account  : arg1,
            market   : arg2,
            sequence : 0,
            ids      : vector[],
        }
    }

    fun record(arg0: &mut Book, arg1: 0x1::option::Option<u128>) {
        assert!(0x1::option::is_some<u128>(&arg1) && 0x1::vector::length<u128>(&arg0.ids) < 2, 5);
        0x1::vector::push_back<u128>(&mut arg0.ids, 0x1::option::destroy_some<u128>(arg1));
    }

    public fun requote<T0, T1>(arg0: &mut Book, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: u64, arg8: u64, arg9: vector<u64>, arg10: vector<u64>, arg11: bool, arg12: bool, arg13: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        assert!(0x2::clock::timestamp_ms(arg6) <= arg8, 6);
        let v0 = if (0x1::vector::is_empty<u64>(&arg9) || 0x1::vector::length<u64>(&arg9) == 3) {
            if (0x1::vector::is_empty<u64>(&arg10) || 0x1::vector::length<u64>(&arg10) == 3) {
                let v1 = 0x1::vector::is_empty<u64>(&arg9) && 0x1::vector::is_empty<u64>(&arg10);
                !v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        if (!0x1::vector::is_empty<u64>(&arg9) && !0x1::vector::is_empty<u64>(&arg10)) {
            assert!(*0x1::vector::borrow<u64>(&arg9, 1) < *0x1::vector::borrow<u64>(&arg10, 1) && *0x1::vector::borrow<u64>(&arg9, 2) != *0x1::vector::borrow<u64>(&arg10, 2), 5);
        };
        let v2 = &mut arg1;
        cancel_all<T0, T1>(arg0, v2, arg2, arg3, arg7, arg13);
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, T1>(arg1, arg2, arg3, arg4, arg5, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg6, arg13);
        if (!0x1::vector::is_empty<u64>(&arg9)) {
            record(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v3, false, *0x1::vector::borrow<u64>(&arg9, 0), *0x1::vector::borrow<u64>(&arg9, 1), 2, 0x1::option::some<u64>(*0x1::vector::borrow<u64>(&arg9, 2)), arg11, 0x1::option::none<u64>()));
        };
        if (!0x1::vector::is_empty<u64>(&arg10)) {
            record(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v3, true, *0x1::vector::borrow<u64>(&arg10, 0), *0x1::vector::borrow<u64>(&arg10, 1), 2, 0x1::option::some<u64>(*0x1::vector::borrow<u64>(&arg10, 2)), arg12, 0x1::option::none<u64>()));
        };
        let (v4, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, T1>(v3, arg2, arg3, true, false);
        v4
    }

    // decompiled from Move bytecode v7
}

