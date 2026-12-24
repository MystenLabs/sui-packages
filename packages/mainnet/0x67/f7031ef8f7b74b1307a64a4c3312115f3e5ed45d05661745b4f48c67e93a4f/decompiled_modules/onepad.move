module 0x67f7031ef8f7b74b1307a64a4c3312115f3e5ed45d05661745b4f48c67e93a4f::onepad {
    struct Coin<phantom T0, phantom T1, phantom T2, phantom T3, phantom T4, phantom T5> has key {
        id: 0x2::object::UID,
    }

    struct Lock<phantom T0> has key {
        id: 0x2::object::UID,
        pool: 0x2::object::ID,
        creator: address,
        position: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position,
    }

    struct Launched has copy, drop {
        coin: 0x1::ascii::String,
        pool: 0x2::object::ID,
        lock: 0x2::object::ID,
        creator: address,
        symbol: 0x1::string::String,
        name: 0x1::string::String,
        icon_url: 0x1::string::String,
        paid: u64,
        got: u64,
    }

    struct Collected has copy, drop {
        pool: 0x2::object::ID,
        coins: u64,
        sui: u64,
    }

    public fun pool<T0>(arg0: &Lock<T0>) : 0x2::object::ID {
        arg0.pool
    }

    public fun collect<T0>(arg0: &mut Lock<T0>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x2::clock::Clock) {
        assert!(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>>(arg2) == arg0.pool, 3);
        let (v0, v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_fee<T0, 0x2::sui::SUI>(arg3, arg1, arg2, &mut arg0.position);
        pay<T0>(v2);
        pay<0x2::sui::SUI>(v3);
        if (v0 > 0 || v1 > 0) {
            let v4 = Collected{
                pool  : arg0.pool,
                coins : v0,
                sui   : v1,
            };
            0x2::event::emit<Collected>(v4);
        };
    }

    public fun creator<T0>(arg0: &Lock<T0>) : address {
        arg0.creator
    }

    public fun launch<T0, T1, T2, T3, T4, T5>(arg0: &mut 0x2::coin_registry::CoinRegistry, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x2::coin::Coin<0x2::sui::SUI>, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::string::length(&arg2) <= 16, 1);
        let (v0, v1) = 0x2::coin_registry::new_currency<Coin<T0, T1, T2, T3, T4, T5>>(arg0, 6, arg2, arg3, arg4, arg5, arg10);
        open_market<Coin<T0, T1, T2, T3, T4, T5>>(v0, v1, arg1, arg2, arg3, arg5, arg6, arg7, arg8, arg9, arg10);
    }

    fun open_market<T0>(arg0: 0x2::coin_registry::CurrencyInitializer<T0>, arg1: 0x2::coin::TreasuryCap<T0>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x2::coin::Coin<0x2::sui::SUI>, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0x2::coin_registry::make_supply_fixed_init<T0>(&mut arg0, arg1);
        0x2::coin_registry::finalize_and_delete_metadata_cap<T0>(arg0, arg10);
        0x1::string::append_utf8(&mut arg3, b"-SUI");
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::create_pool_and_get_object<T0, 0x2::sui::SUI, 0x2::sui::SUI>(arg9, arg2, *0x1::string::as_bytes(&arg3), *0x1::string::as_bytes(&arg5), *0x1::string::as_bytes(&arg3), 6, *0x1::string::as_bytes(&arg5), b"SUI", 9, b"", 200, 10000, 822870346467322896, 0x2::coin::into_balance<0x2::sui::SUI>(arg6), arg10);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::set_manager<T0, 0x2::sui::SUI>(arg2, &mut v0, @0x0, arg10);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, 0x2::sui::SUI>(arg2, &mut v0, 4294905096, 443600, arg10);
        let (_, v3, v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::add_liquidity_with_fixed_amount<T0, 0x2::sui::SUI>(arg9, arg2, &mut v0, &mut v1, 0x2::coin::mint_balance<T0>(&mut arg1, 1000000000000000), 0x2::balance::zero<0x2::sui::SUI>(), 1000000000000000, true);
        let v6 = v4;
        assert!(v3 == 0, 2);
        0x2::balance::destroy_zero<0x2::sui::SUI>(v5);
        if (0x2::balance::value<T0>(&v6) > 0) {
            0x2::balance::send_funds<T0>(v6, @0x0);
        } else {
            0x2::balance::destroy_zero<T0>(v6);
        };
        let v7 = 0x2::tx_context::sender(arg10);
        let v8 = 0x2::coin::value<0x2::sui::SUI>(&arg7);
        let v9 = 0;
        if (v8 > 0) {
            let (v10, v11) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, 0x2::sui::SUI>(arg9, arg2, &mut v0, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<0x2::sui::SUI>(arg7), false, true, v8, arg8, 79226673515401279992447579054);
            let v12 = v11;
            let v13 = v10;
            v9 = 0x2::balance::value<T0>(&v13);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v13, arg10), v7);
            if (0x2::balance::value<0x2::sui::SUI>(&v12) > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v12, arg10), v7);
            } else {
                0x2::balance::destroy_zero<0x2::sui::SUI>(v12);
            };
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg7);
        };
        let v14 = 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, 0x2::sui::SUI>>(&v0);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::share_pool_object<T0, 0x2::sui::SUI>(v0);
        let v15 = Lock<T0>{
            id       : 0x2::object::new(arg10),
            pool     : v14,
            creator  : v7,
            position : v1,
        };
        let v16 = Launched{
            coin     : 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>()),
            pool     : v14,
            lock     : 0x2::object::id<Lock<T0>>(&v15),
            creator  : v7,
            symbol   : arg3,
            name     : arg4,
            icon_url : arg5,
            paid     : v8,
            got      : v9,
        };
        0x2::event::emit<Launched>(v16);
        0x2::transfer::share_object<Lock<T0>>(v15);
    }

    fun pay<T0>(arg0: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(arg0, @0x1ef3ef078ecdb16e934adeaf6b7be7f6192833895e2b7c1d2e48cda519f0a5cd);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    // decompiled from Move bytecode v7
}

