module 0xde6f056cb09c02b70d1d8d4887a1522e3bcfc943a5a545371996671165a85d21::guard {
    struct FirstPool has drop {
        id: address,
        a_to_b: bool,
        sqrt_price: u128,
        tick_bits: u32,
        liquidity: u128,
        fee_rate: u64,
    }

    struct RouteState<phantom T0> {
        user_digest: vector<u8>,
        amount_in: u64,
        min_gross_profit: u64,
        expires_at_ms: u64,
        first: FirstPool,
        pools: vector<address>,
    }

    struct Receipt<phantom T0, phantom T1> {
        route: RouteState<T0>,
        funds: 0x2::balance::Balance<T1>,
    }

    struct BackrunEvent has copy, drop {
        sender: address,
        user_digest: vector<u8>,
        base: 0x1::type_name::TypeName,
        pools: vector<address>,
        amount_in: u64,
        amount_out: u64,
        gross_profit: u64,
    }

    public(friend) fun begin_hop<T0, T1>(arg0: Receipt<T0, T1>, arg1: address, arg2: bool, arg3: u128, arg4: u32, arg5: u128, arg6: u64, arg7: &0x2::clock::Clock) : (RouteState<T0>, 0x2::balance::Balance<T1>) {
        let Receipt {
            route : v0,
            funds : v1,
        } = arg0;
        let v2 = v0;
        check_clock(arg7, v2.expires_at_ms);
        assert!(0x1::vector::length<address>(&v2.pools) < 3 && !0x1::vector::contains<address>(&v2.pools, &arg1), 5);
        if (0x1::vector::is_empty<address>(&v2.pools)) {
            let v3 = &v2.first;
            assert!(arg1 == v3.id, 2);
            assert!(arg2 == v3.a_to_b, 3);
            let v4 = if (arg3 == v3.sqrt_price) {
                if (arg4 == v3.tick_bits) {
                    if (arg5 == v3.liquidity) {
                        arg6 == v3.fee_rate
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v4, 4);
        };
        0x1::vector::push_back<address>(&mut v2.pools, arg1);
        (v2, v1)
    }

    fun check_clock(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) < arg1, 1);
    }

    public(friend) fun check_first_pool(arg0: u128, arg1: u32, arg2: u128, arg3: u64, arg4: u128, arg5: u32, arg6: u128, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock) {
        check_clock(arg9, arg8);
        let v0 = if (arg0 == arg4) {
            if (arg1 == arg5) {
                if (arg2 == arg6) {
                    arg3 == arg7
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
    }

    public(friend) fun destroy_no_refund<T0>(arg0: 0x2::balance::Balance<T0>) {
        expect_exact(0, 0x2::balance::value<T0>(&arg0));
        0x2::balance::destroy_zero<T0>(arg0);
    }

    public(friend) fun end_hop<T0, T1>(arg0: RouteState<T0>, arg1: 0x2::balance::Balance<T1>) : Receipt<T0, T1> {
        assert!(0x2::balance::value<T1>(&arg1) > 0, 7);
        Receipt<T0, T1>{
            route : arg0,
            funds : arg1,
        }
    }

    public(friend) fun expect_exact(arg0: u64, arg1: u64) {
        assert!(arg0 == arg1, 6);
    }

    public fun finish<T0>(arg0: Receipt<T0, T0>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        let Receipt {
            route : v0,
            funds : v1,
        } = arg0;
        let v2 = v1;
        let RouteState {
            user_digest      : v3,
            amount_in        : v4,
            min_gross_profit : v5,
            expires_at_ms    : v6,
            first            : _,
            pools            : v8,
        } = v0;
        let v9 = v8;
        check_clock(arg1, v6);
        assert!(0x1::vector::length<address>(&v9) >= 2, 5);
        let v10 = 0x2::balance::value<T0>(&v2);
        assert!((v10 as u128) >= (v4 as u128) + (v5 as u128), 8);
        let v11 = 0x2::tx_context::sender(arg2);
        let v12 = BackrunEvent{
            sender       : v11,
            user_digest  : v3,
            base         : 0x1::type_name::with_defining_ids<T0>(),
            pools        : v9,
            amount_in    : v4,
            amount_out   : v10,
            gross_profit : v10 - v4,
        };
        0x2::event::emit<BackrunEvent>(v12);
        0x2::balance::send_funds<T0>(v2, v11);
    }

    public fun start<T0>(arg0: 0x2::coin::Coin<T0>, arg1: vector<u8>, arg2: address, arg3: bool, arg4: u128, arg5: u32, arg6: u128, arg7: u64, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock) : Receipt<T0, T0> {
        check_clock(arg10, arg8);
        let v0 = 0x2::coin::value<T0>(&arg0);
        let v1 = if (0x1::vector::length<u8>(&arg1) == 32) {
            if (arg2 != @0x0) {
                if (arg4 > 0) {
                    if (arg6 > 0) {
                        if (v0 > 0) {
                            arg9 > 0
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 0);
        let v2 = FirstPool{
            id         : arg2,
            a_to_b     : arg3,
            sqrt_price : arg4,
            tick_bits  : arg5,
            liquidity  : arg6,
            fee_rate   : arg7,
        };
        let v3 = RouteState<T0>{
            user_digest      : arg1,
            amount_in        : v0,
            min_gross_profit : arg9,
            expires_at_ms    : arg8,
            first            : v2,
            pools            : vector[],
        };
        Receipt<T0, T0>{
            route : v3,
            funds : 0x2::coin::into_balance<T0>(arg0),
        }
    }

    // decompiled from Move bytecode v7
}

