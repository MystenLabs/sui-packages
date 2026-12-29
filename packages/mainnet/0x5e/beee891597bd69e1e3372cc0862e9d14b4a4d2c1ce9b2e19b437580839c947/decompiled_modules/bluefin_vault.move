module 0x5ebeee891597bd69e1e3372cc0862e9d14b4a4d2c1ce9b2e19b437580839c947::bluefin_vault {
    struct Created has copy, drop {
        owner: address,
        vault_id: 0x2::object::ID,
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
        position: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>,
        entry_a: u64,
        entry_b: u64,
    }

    struct SwapReceipt<phantom T0, phantom T1> {
        vault_id: 0x2::object::ID,
        a_to_b: bool,
        amount_in: u64,
        min_out: u64,
        spot: u128,
    }

    public fun collect_reward<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        check_exit<T0, T1>(arg0, arg2, arg3, arg4);
        pay_owner<T2>(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, T2>(arg3, arg1, arg2, 0x1::option::borrow_mut<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position)), arg0.owner, arg4);
    }

    fun begin<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::object::ID, arg2: u128, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : SwapReceipt<T0, T1> {
        check_idle<T0, T1>(arg0, arg1, arg2, arg6, arg7);
        assert!(arg0.allow_swap, 6);
        assert!(arg4 > 0, 8);
        assert!(arg5 > 0, 9);
        arg0.swapping = true;
        SwapReceipt<T0, T1>{
            vault_id  : 0x2::object::id<Vault<T0, T1>>(arg0),
            a_to_b    : arg3,
            amount_in : arg4,
            min_out   : arg5,
            spot      : arg2,
        }
    }

    public fun begin_a_to_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, SwapReceipt<T0, T1>) {
        let v0 = begin<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), true, arg2, arg3, arg4, arg5);
        (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.balance_a, arg2), arg5), v0)
    }

    public fun begin_b_to_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, SwapReceipt<T0, T1>) {
        let v0 = begin<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), false, arg2, arg3, arg4, arg5);
        (0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.balance_b, arg2), arg5), v0)
    }

    fun check_exit<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        if (0x2::tx_context::sender(arg3) != arg0.owner) {
            check_operator<T0, T1>(arg0, arg2, arg3);
        };
        assert!(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1) == arg0.pool_id, 0);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 7);
    }

    fun check_idle<T0, T1>(arg0: &Vault<T0, T1>, arg1: 0x2::object::ID, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        check_operator<T0, T1>(arg0, arg3, arg4);
        assert!(arg0.pool_id == arg1, 0);
        assert!(!arg0.swapping, 11);
        assert!(0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 7);
        assert!(arg0.min_sqrt < arg2 && arg2 < arg0.max_sqrt, 5);
    }

    fun check_operator<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.operator, 2);
        assert!(!arg0.revoked, 4);
        assert!(arg0.expires_ms == 0 || 0x2::clock::timestamp_ms(arg1) < arg0.expires_ms, 3);
    }

    public fun close<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        check_exit<T0, T1>(arg0, arg2, arg5, arg6);
        let v0 = 0x1::option::extract<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position);
        let (_, _, v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::remove_liquidity<T0, T1>(arg1, arg2, &mut v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v0), arg5);
        let v5 = v4;
        let v6 = v3;
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v0) == 0, 7);
        assert!(0x2::balance::value<T0>(&v6) >= arg3 && 0x2::balance::value<T1>(&v5) >= arg4, 9);
        0x2::balance::join<T0>(&mut arg0.balance_a, v6);
        0x2::balance::join<T1>(&mut arg0.balance_b, v5);
        let (_, _, v9, v10) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_fee<T0, T1>(arg5, arg1, arg2, &mut v0);
        0x2::balance::join<T0>(&mut arg0.balance_a, v9);
        0x2::balance::join<T1>(&mut arg0.balance_b, v10);
        let (v11, v12) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::get_accrued_fee(&v0);
        let v13 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::is_empty(&v0)) {
            if (v11 == 0) {
                v12 == 0
            } else {
                false
            }
        } else {
            false
        };
        if (v13) {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::close_position_v2<T0, T1>(arg5, arg1, arg2, v0);
        } else {
            0x2::transfer::public_transfer<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(v0, arg0.owner);
        };
        arg0.entry_a = 0;
        arg0.entry_b = 0;
    }

    public fun create<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u64, arg5: u128, arg6: u128, arg7: bool, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 > 0, 3);
        deposit<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    public fun create_permanent<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u128, arg5: u128, arg6: bool, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        deposit<T0, T1>(arg0, arg1, arg2, arg3, 0, arg4, arg5, arg6, arg7, arg8);
    }

    fun deposit<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: address, arg4: u64, arg5: u128, arg6: u128, arg7: bool, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::min_sqrt_price() <= arg5 && arg6 <= 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::max_sqrt_price(), 5);
        let v0 = new_vault<T0, T1>(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        let v1 = Created{
            owner    : v0.owner,
            vault_id : 0x2::object::id<Vault<T0, T1>>(&v0),
        };
        0x2::event::emit<Created>(v1);
        0x2::transfer::share_object<Vault<T0, T1>>(v0);
    }

    fun new_vault<T0, T1>(arg0: 0x2::object::ID, arg1: u128, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: address, arg5: u64, arg6: u128, arg7: u128, arg8: bool, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : Vault<T0, T1> {
        let v0 = 0x2::tx_context::sender(arg10);
        let v1 = 0x2::clock::timestamp_ms(arg9);
        assert!(arg4 != v0 && arg4 != @0x0, 2);
        assert!(arg5 == 0 || v1 < arg5 && arg5 - v1 <= 604800000, 3);
        assert!(arg6 < arg1 && arg1 < arg7, 5);
        assert!(0x2::coin::value<T0>(&arg2) > 0 || 0x2::coin::value<T1>(&arg3) > 0, 8);
        Vault<T0, T1>{
            id         : 0x2::object::new(arg10),
            pool_id    : arg0,
            owner      : v0,
            operator   : arg4,
            expires_ms : arg5,
            min_sqrt   : arg6,
            max_sqrt   : arg7,
            allow_swap : arg8,
            swapping   : false,
            revoked    : false,
            balance_a  : 0x2::coin::into_balance<T0>(arg2),
            balance_b  : 0x2::coin::into_balance<T1>(arg3),
            position   : 0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(),
            entry_a    : 0,
            entry_b    : 0,
        }
    }

    public fun open<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u32, arg4: u32, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg2);
        check_idle<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg2), v0, arg8, arg9);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, T1>(arg1, arg2, arg3, arg4, arg9);
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::pool_id(&v1) == arg0.pool_id, 0);
        let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::lower_tick(&v1);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::upper_tick(&v1);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(v3, v2)) <= 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_spacing<T0, T1>(arg2) * 2, 10);
        let v4 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::get_sqrt_price_at_tick(v2);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::get_sqrt_price_at_tick(v3);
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
        let v7 = 0x1::u64::min(arg6, 0x2::balance::value<T0>(&arg0.balance_a));
        let v8 = 0x1::u64::min(arg7, 0x2::balance::value<T1>(&arg0.balance_b));
        let (v9, v10, v11, v12) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::add_liquidity<T0, T1>(arg8, arg1, arg2, &mut v1, 0x2::balance::split<T0>(&mut arg0.balance_a, v7), 0x2::balance::split<T1>(&mut arg0.balance_b, v8), arg5);
        let v13 = v12;
        let v14 = v11;
        let v15 = if (v9 > 0) {
            if (v10 > 0) {
                if (v9 + 0x2::balance::value<T0>(&v14) == v7) {
                    v10 + 0x2::balance::value<T1>(&v13) == v8
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v15, 8);
        assert!(arg5 > 0 && 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v1) == arg5, 7);
        0x2::balance::join<T0>(&mut arg0.balance_a, v14);
        0x2::balance::join<T1>(&mut arg0.balance_b, v13);
        0x1::option::fill<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position, v1);
        arg0.entry_a = v9;
        arg0.entry_b = v10;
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

    fun settle<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::object::ID, arg2: u128, arg3: SwapReceipt<T0, T1>, arg4: bool, arg5: u64) {
        let SwapReceipt {
            vault_id  : v0,
            a_to_b    : v1,
            amount_in : v2,
            min_out   : v3,
            spot      : v4,
        } = arg3;
        let v5 = if (arg0.swapping) {
            if (0x2::object::id<Vault<T0, T1>>(arg0) == v0) {
                arg4 == v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 11);
        assert!(arg1 == arg0.pool_id, 0);
        assert!(arg0.min_sqrt <= arg2 && arg2 <= arg0.max_sqrt, 5);
        let v6 = if (v1) {
            arg0.min_sqrt
        } else {
            arg0.max_sqrt
        };
        0x5ebeee891597bd69e1e3372cc0862e9d14b4a4d2c1ce9b2e19b437580839c947::vault::check_swap(v1, v2, arg5, v3, v4, v6);
        arg0.swapping = false;
    }

    public fun settle_a_to_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: SwapReceipt<T0, T1>, arg3: 0x2::coin::Coin<T1>) {
        settle<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg2, true, 0x2::coin::value<T1>(&arg3));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg3));
    }

    public fun settle_b_to_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: SwapReceipt<T0, T1>, arg3: 0x2::coin::Coin<T0>) {
        settle<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg2, false, 0x2::coin::value<T0>(&arg3));
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg3));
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
        if (0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v15)) {
            0x2::transfer::public_transfer<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(0x1::option::destroy_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(v15), v2);
        } else {
            0x1::option::destroy_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(v15);
        };
        pay_owner<T0>(v10, v2, arg1);
        pay_owner<T1>(v11, v2, arg1);
        0x2::object::delete(v0);
    }

    // decompiled from Move bytecode v7
}

