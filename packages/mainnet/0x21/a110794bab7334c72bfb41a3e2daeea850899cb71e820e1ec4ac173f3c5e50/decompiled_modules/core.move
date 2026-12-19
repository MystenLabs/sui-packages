module 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::core {
    public fun assert_sponsor_spend(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg0 > arg1, 1005);
        let v0 = arg0 - arg1;
        assert!(arg2 >= v0, 1005);
        arg2 - v0
    }

    public fun check_active_id(arg0: u32, arg1: bool, arg2: u32, arg3: bool) {
        if (!arg3) {
            return
        };
        if (arg1) {
            assert!(arg0 >= arg2, 1002);
        } else {
            assert!(arg0 <= arg2, 1002);
        };
    }

    public fun check_min_out(arg0: u64, arg1: u64) {
        if (arg1 == 0) {
            return
        };
        assert!(arg0 >= arg1, 1003);
    }

    public fun check_sqrt_price(arg0: u128, arg1: bool, arg2: u128) {
        if (arg2 == 0) {
            return
        };
        if (arg1) {
            assert!(arg0 >= arg2, 1002);
        } else {
            assert!(arg0 <= arg2, 1002);
        };
    }

    public(friend) fun exact_pay_refund_excess<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 1006);
        if (v0 > arg1) {
            send_or_destroy_balance<T0>(0x2::balance::split<T0>(&mut arg0, v0 - arg1), arg2);
        };
        arg0
    }

    public fun fold_coin<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: 0x2::coin::Coin<T0>) {
        if (0x2::coin::value<T0>(&arg1) > 0) {
            0x2::balance::join<T0>(arg0, 0x2::coin::into_balance<T0>(arg1));
        } else {
            0x2::coin::destroy_zero<T0>(arg1);
        };
    }

    public fun redeem_and_split_dyn<T0>(arg0: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<T0>>, arg1: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::redeem_funds<T0>(arg0);
        let v1 = 0x2::balance::value<T0>(&v0);
        let v2 = if (arg1 < v1) {
            arg1
        } else {
            v1
        };
        (0x2::balance::split<T0>(&mut v0, v2), v0)
    }

    public fun safe_split<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T0>(arg0);
        assert!(v0 > arg2, 1004);
        let v1 = v0 - arg2;
        let v2 = if (arg1 < v1) {
            arg1
        } else {
            v1
        };
        0x2::balance::split<T0>(arg0, v2)
    }

    public(friend) fun send_or_destroy_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(arg0, arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public(friend) fun send_or_destroy_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address) {
        if (0x2::coin::value<T0>(&arg0) > 0) {
            0x2::coin::send_funds<T0>(arg0, arg1);
        } else {
            0x2::coin::destroy_zero<T0>(arg0);
        };
    }

    public fun settle_ab<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) : u64 {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 1001);
        send_or_destroy_balance<T0>(arg0, arg2);
        v0
    }

    public fun settle_ab_with_rem<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: address) : u64 {
        0x2::balance::join<T0>(&mut arg0, arg1);
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg2, 1001);
        send_or_destroy_balance<T0>(arg0, arg3);
        v0
    }

    public fun settle_db3_coins<T0, T1, T2>(arg0: 0x2::coin::Coin<T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T2>, arg3: address) : 0x2::balance::Balance<T1> {
        send_or_destroy_coin<T2>(arg2, arg3);
        send_or_destroy_coin<T0>(arg1, arg3);
        0x2::coin::into_balance<T1>(arg0)
    }

    public fun settle_db3_coins_keep_rem<T0, T1, T2>(arg0: 0x2::coin::Coin<T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T2>, arg3: address) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        send_or_destroy_coin<T2>(arg2, arg3);
        (0x2::coin::into_balance<T1>(arg0), 0x2::coin::into_balance<T0>(arg1))
    }

    public fun settle_profit<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) : u64 {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 1001);
        send_or_destroy_balance<T0>(arg0, arg2);
        v0
    }

    public(friend) fun split_repay_and_settle<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) : (0x2::balance::Balance<T0>, u64) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!((v0 as u128) >= (arg1 as u128) + (arg2 as u128), 1006);
        send_or_destroy_balance<T0>(arg0, arg3);
        (0x2::balance::split<T0>(&mut arg0, arg1), v0 - arg1)
    }

    // decompiled from Move bytecode v7
}

