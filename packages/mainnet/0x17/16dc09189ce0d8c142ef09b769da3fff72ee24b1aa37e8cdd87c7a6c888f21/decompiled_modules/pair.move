module 0x1716dc09189ce0d8c142ef09b769da3fff72ee24b1aa37e8cdd87c7a6c888f21::pair {
    struct PairQueued has copy, drop {
        market_id: 0x2::object::ID,
        above_record_id: u64,
        below_record_id: u64,
        above_account_id: 0x2::object::ID,
        below_account_id: 0x2::object::ID,
        lower_tick: u64,
        upper_tick: u64,
        max_cost: u64,
        min_quantity_above: u64,
        min_quantity_below: u64,
        order_fee: u64,
    }

    public fun assert_pair(arg0: &0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::queue::MarketQueue, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: 0x2::object::ID, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg11) > 0, 20);
        assert!(arg1 != arg2, 0);
        let v0 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::queue::order(arg0, arg1);
        assert!(0x1::option::is_some<0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::OrderView>(&v0), 1);
        let v1 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::queue::order(arg0, arg2);
        assert!(0x1::option::is_some<0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::OrderView>(&v1), 2);
        let v2 = 0x1::option::borrow<0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::OrderView>(&v0);
        let v3 = 0x1::option::borrow<0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::OrderView>(&v1);
        let v4 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::request(v2);
        let v5 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::request(v3);
        let v6 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::escrow(v2);
        let v7 = 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::escrow(v3);
        assert_pair_fields(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::status(v2), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::kind(v2), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::account_id(v2), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::lower_tick(&v4), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::higher_tick(&v4), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::max_cost(&v4), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::min_quantity(&v4), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::order_fee(&v6), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::status(v3), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::kind(v3), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::account_id(v3), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::lower_tick(&v5), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::higher_tick(&v5), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::max_cost(&v5), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::min_quantity(&v5), 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::order_fee(&v7));
        let v8 = PairQueued{
            market_id          : 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::queue::expiry_market_id(arg0),
            above_record_id    : arg1,
            below_record_id    : arg2,
            above_account_id   : arg3,
            below_account_id   : arg4,
            lower_tick         : arg5,
            upper_tick         : arg6,
            max_cost           : arg7,
            min_quantity_above : arg8,
            min_quantity_below : arg9,
            order_fee          : arg10,
        };
        0x2::event::emit<PairQueued>(v8);
    }

    fun assert_pair_fields(arg0: u64, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u8, arg11: u8, arg12: 0x2::object::ID, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u64, arg18: u8, arg19: u8, arg20: 0x2::object::ID, arg21: u64, arg22: u64, arg23: u64, arg24: u64, arg25: u64) {
        assert!(arg0 != arg1, 0);
        assert!(arg2 != arg3, 3);
        assert!(arg10 == 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::status_pending(), 6);
        assert!(arg18 == 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::status_pending(), 7);
        assert!(arg11 == 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::kind_exact_cost(), 4);
        assert!(arg19 == 0x7cd41de311f8f3efb2c239b38773a4010fce3bef0120cd55f479843077c98903::order_queue::kind_exact_cost(), 5);
        assert!(arg12 == arg2, 8);
        assert!(arg20 == arg3, 9);
        assert!(arg12 != arg20, 3);
        assert!(arg13 == arg4, 10);
        assert!(arg14 == 1073741823, 11);
        assert!(arg21 == 0, 12);
        assert!(arg22 == arg5, 13);
        assert!(arg15 == arg6, 14);
        assert!(arg23 == arg6, 15);
        assert!(arg16 == arg7, 16);
        assert!(arg24 == arg8, 17);
        assert!(arg17 == arg9, 18);
        assert!(arg25 == arg9, 19);
    }

    // decompiled from Move bytecode v7
}

