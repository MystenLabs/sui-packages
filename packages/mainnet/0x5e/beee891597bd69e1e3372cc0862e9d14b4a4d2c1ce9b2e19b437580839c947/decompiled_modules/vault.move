module 0x5ebeee891597bd69e1e3372cc0862e9d14b4a4d2c1ce9b2e19b437580839c947::vault {
    struct Created has copy, drop {
        owner: address,
        vault_id: 0x2::object::ID,
    }

    struct SwapReceipt<phantom T0, phantom T1> {
        vault_id: 0x2::object::ID,
        a_to_b: bool,
        amount_in: u64,
        min_out: u64,
        spot: u128,
    }

    struct Vault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        pool_id: 0x2::object::ID,
        owner: address,
        operator: address,
        expires_ms: u64,
        min_sqrt: u128,
        max_sqrt: u128,
        allow_swap: bool,
        swapping: bool,
        revoked: bool,
        balance_a: 0x2::balance::Balance<T0>,
        balance_b: 0x2::balance::Balance<T1>,
        position: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>,
        entry_a: u64,
        entry_b: u64,
    }

    public fun collect_reward<T0, T1, T2>(arg0: &Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::rewarder::RewarderGlobalVault, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        check_exit<T0, T1>(arg0, arg2, arg4, arg5);
        pay_owner<T2>(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_reward<T0, T1, T2>(arg1, arg2, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), arg3, true, arg4), arg0.owner, arg5);
    }

    public fun begin_a_to_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, SwapReceipt<T0, T1>) {
        let v0 = begin_swap<T0, T1>(arg0, arg1, true, arg2, arg3, arg4, arg5);
        (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.balance_a, arg2), arg5), v0)
    }

    public fun begin_b_to_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, SwapReceipt<T0, T1>) {
        let v0 = begin_swap<T0, T1>(arg0, arg1, false, arg2, arg3, arg4, arg5);
        (0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.balance_b, arg2), arg5), v0)
    }

    fun begin_swap<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : SwapReceipt<T0, T1> {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_allow_swap<T0, T1>(arg1), 0);
        assert!(arg0.allow_swap, 6);
        assert!(arg3 > 0, 8);
        assert!(arg4 > 0, 9);
        arg0.swapping = true;
        SwapReceipt<T0, T1>{
            vault_id  : 0x2::object::id<Vault<T0, T1>>(arg0),
            a_to_b    : arg2,
            amount_in : arg3,
            min_out   : arg4,
            spot      : check_idle<T0, T1>(arg0, arg1, arg5, arg6),
        }
    }

    fun check_exit<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        if (0x2::tx_context::sender(arg3) != arg0.owner) {
            check_operator<T0, T1>(arg0, arg2, arg3);
        };
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1) == arg0.pool_id, 0);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 7);
    }

    fun check_idle<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : u128 {
        check_operator<T0, T1>(arg0, arg2, arg3);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1) == arg0.pool_id, 0);
        assert!(0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 7);
        assert!(!arg0.swapping, 11);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        assert!(arg0.min_sqrt < v0 && v0 < arg0.max_sqrt, 5);
        v0
    }

    fun check_operator<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.operator, 2);
        assert!(!arg0.revoked, 4);
        assert!(arg0.expires_ms == 0 || 0x2::clock::timestamp_ms(arg1) < arg0.expires_ms, 3);
    }

    public(friend) fun check_swap(arg0: bool, arg1: u64, arg2: u64, arg3: u64, arg4: u128, arg5: u128) {
        assert!(arg3 > 0 && arg2 >= arg3, 9);
        let v0 = (arg1 as u256);
        let v1 = (arg2 as u256);
        let (v2, v3) = if (arg0) {
            assert!(v1 * 340282366920938463463374607431768211456 >= v0 * (arg5 as u256) * (arg5 as u256), 5);
            (v0 * (arg4 as u256) * (arg4 as u256), v1 * 340282366920938463463374607431768211456)
        } else {
            assert!(v1 * (arg5 as u256) * (arg5 as u256) >= v0 * 340282366920938463463374607431768211456, 5);
            (v0 * 340282366920938463463374607431768211456, v1 * (arg4 as u256) * (arg4 as u256))
        };
        assert!(v3 >= v2 - v2 / 200, 9);
    }

    public fun close<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        check_exit<T0, T1>(arg0, arg2, arg5, arg6);
        let v0 = 0x1::option::extract<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position);
        let (v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg1, arg2, &mut v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&v0), arg5);
        let v3 = v2;
        let v4 = v1;
        assert!(0x2::balance::value<T0>(&v4) >= arg3 && 0x2::balance::value<T1>(&v3) >= arg4, 9);
        0x2::balance::join<T0>(&mut arg0.balance_a, v4);
        0x2::balance::join<T1>(&mut arg0.balance_b, v3);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_allow_collect_fee<T0, T1>(arg2)) {
            let (v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg1, arg2, &v0, false);
            0x2::balance::join<T0>(&mut arg0.balance_a, v5);
            0x2::balance::join<T1>(&mut arg0.balance_b, v6);
        };
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::is_empty(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::borrow_position_info<T0, T1>(arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v0)))) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::close_position<T0, T1>(arg1, arg2, v0);
        } else {
            0x2::transfer::public_transfer<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v0, arg0.owner);
        };
        arg0.entry_a = 0;
        arg0.entry_b = 0;
    }

    public fun create<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u64, arg5: u128, arg6: u128, arg7: bool, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 != 0, 3);
        share_vault<T0, T1>(new_vault<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9));
    }

    public fun create_permanent<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u128, arg5: u128, arg6: bool, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        share_vault<T0, T1>(new_vault<T0, T1>(arg0, arg1, arg2, arg3, 0, arg4, arg5, arg6, arg7, arg8));
    }

    fun new_vault<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u64, arg5: u128, arg6: u128, arg7: bool, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Vault<T0, T1> {
        let v0 = 0x2::tx_context::sender(arg9);
        let v1 = 0x2::clock::timestamp_ms(arg8);
        assert!(arg3 != @0x0 && arg3 != v0, 2);
        assert!(arg4 == 0 || v1 < arg4 && arg4 - v1 <= 604800000, 3);
        assert!(0x2::coin::value<T0>(&arg1) > 0 || 0x2::coin::value<T1>(&arg2) > 0, 8);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0);
        let v3 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price() <= arg5) {
            if (arg5 < v2) {
                if (v2 < arg6) {
                    arg6 <= 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price()
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 5);
        Vault<T0, T1>{
            id         : 0x2::object::new(arg9),
            pool_id    : 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg0),
            owner      : v0,
            operator   : arg3,
            expires_ms : arg4,
            min_sqrt   : arg5,
            max_sqrt   : arg6,
            allow_swap : arg7,
            swapping   : false,
            revoked    : false,
            balance_a  : 0x2::coin::into_balance<T0>(arg1),
            balance_b  : 0x2::coin::into_balance<T1>(arg2),
            position   : 0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(),
            entry_a    : 0,
            entry_b    : 0,
        }
    }

    public fun open<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u32, arg4: u32, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = check_idle<T0, T1>(arg0, arg2, arg8, arg9);
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg1, arg2, arg3, arg4, arg9);
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(&v1);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(v3, v2)) <= 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg2) * 2, 10);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::get_sqrt_price_at_tick(v2);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::get_sqrt_price_at_tick(v3);
        let v6 = if (arg0.min_sqrt <= v4) {
            if (v4 < v0) {
                if (v0 < v5) {
                    v5 <= arg0.max_sqrt
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 10);
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg1, arg2, &mut v1, arg5, arg8);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v7);
        let v10 = if (v8 > 0) {
            if (v9 > 0) {
                if (v8 <= arg6) {
                    v9 <= arg7
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v10, 8);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg0.balance_a, v8), 0x2::balance::split<T1>(&mut arg0.balance_b, v9), v7);
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, v1);
        arg0.entry_a = v8;
        arg0.entry_b = v9;
    }

    fun pay_owner<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun revoke<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        arg0.revoked = true;
    }

    public fun settle_a_to_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: SwapReceipt<T0, T1>, arg3: 0x2::coin::Coin<T1>) {
        settle_swap<T0, T1>(arg0, arg1, arg2, true, 0x2::coin::value<T1>(&arg3));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg3));
    }

    public fun settle_b_to_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: SwapReceipt<T0, T1>, arg3: 0x2::coin::Coin<T0>) {
        settle_swap<T0, T1>(arg0, arg1, arg2, false, 0x2::coin::value<T0>(&arg3));
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg3));
    }

    fun settle_swap<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: SwapReceipt<T0, T1>, arg3: bool, arg4: u64) {
        let SwapReceipt {
            vault_id  : v0,
            a_to_b    : v1,
            amount_in : v2,
            min_out   : v3,
            spot      : v4,
        } = arg2;
        let v5 = if (arg0.swapping) {
            if (0x2::object::id<Vault<T0, T1>>(arg0) == v0) {
                arg3 == v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 11);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1) == arg0.pool_id, 0);
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        assert!(arg0.min_sqrt <= v6 && v6 <= arg0.max_sqrt, 5);
        let v7 = if (v1) {
            arg0.min_sqrt
        } else {
            arg0.max_sqrt
        };
        check_swap(v1, v2, arg4, v3, v4, v7);
        arg0.swapping = false;
    }

    fun share_vault<T0, T1>(arg0: Vault<T0, T1>) {
        let v0 = Created{
            owner    : arg0.owner,
            vault_id : 0x2::object::id<Vault<T0, T1>>(&arg0),
        };
        0x2::event::emit<Created>(v0);
        0x2::transfer::share_object<Vault<T0, T1>>(arg0);
    }

    public fun withdraw<T0, T1>(arg0: Vault<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.swapping, 11);
        let Vault {
            id         : v0,
            pool_id    : _,
            owner      : v2,
            operator   : _,
            expires_ms : _,
            min_sqrt   : _,
            max_sqrt   : _,
            allow_swap : _,
            swapping   : _,
            revoked    : _,
            balance_a  : v10,
            balance_b  : v11,
            position   : v12,
            entry_a    : _,
            entry_b    : _,
        } = arg0;
        let v15 = v12;
        if (0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v15)) {
            0x2::transfer::public_transfer<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(0x1::option::destroy_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v15), v2);
        } else {
            0x1::option::destroy_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v15);
        };
        pay_owner<T0>(v10, v2, arg1);
        pay_owner<T1>(v11, v2, arg1);
        0x2::object::delete(v0);
    }

    // decompiled from Move bytecode v7
}

