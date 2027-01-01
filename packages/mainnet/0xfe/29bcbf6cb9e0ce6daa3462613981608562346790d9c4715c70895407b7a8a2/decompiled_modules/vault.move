module 0xa7e35a0d2849df322d4301f7e459edd65b94bb4a03b3cca8006266ad9612c5d1::vault {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct PoolCfg has copy, drop, store {
        pool_obj: address,
        tick_spacing: u32,
        active: bool,
        max_ticks: u32,
    }

    struct PoolStat has drop, store {
        deployed: u64,
        pos_id: 0x2::object::ID,
        tick_lower: u32,
        tick_upper: u32,
    }

    struct Vault has key {
        id: 0x2::object::UID,
        owner: address,
        keeper: address,
        binance: address,
        paused: bool,
        total_cash: u64,
        total_deployed: u64,
        pools: 0x2::table::Table<u64, PoolCfg>,
        stats: 0x2::table::Table<u64, PoolStat>,
        pool_index: 0x2::table::Table<address, u64>,
        pool_count: u64,
        harvested_cetus: u64,
        redeemed_cetus: u64,
        redeemed_sui: u64,
    }

    struct Deposited has copy, drop {
        from: address,
        amount: u64,
        cash: u64,
    }

    struct Built has copy, drop {
        idx: u64,
        pos_id: 0x2::object::ID,
        sui_in: u64,
        tick_lower: u32,
        tick_upper: u32,
    }

    struct Appended has copy, drop {
        idx: u64,
        sui_in: u64,
    }

    struct Harvested has copy, drop {
        idx: u64,
        sui_in: u64,
        cetus_to_binance: u64,
    }

    struct Redeemed has copy, drop {
        idx: u64,
        ratio_bps: u64,
        cetus_in: u64,
        sui_to_binance: u64,
    }

    struct BinanceChanged has copy, drop {
        prev: address,
        next: address,
    }

    struct KeeperChanged has copy, drop {
        prev: address,
        next: address,
    }

    struct PoolAdded has copy, drop {
        idx: u64,
        pool: address,
        tick_spacing: u32,
    }

    struct PoolRemoved has copy, drop {
        idx: u64,
    }

    struct PausedSet has copy, drop {
        paused: bool,
    }

    struct MaxTicksSet has copy, drop {
        idx: u64,
        max_ticks: u32,
    }

    fun a_to_b(arg0: u64, arg1: u128) : u64 {
        (((arg0 as u128) * (arg1 >> 32) / 4294967296 * (arg1 >> 32) / 4294967296) as u64)
    }

    public fun add_initial_pool<T0, T1>(arg0: &mut Vault, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u32, arg3: &0x2::tx_context::TxContext) {
        assert_keeper(arg0, arg3);
        assert!(arg0.pool_count == 0, 5);
        let v0 = 0x2::object::id_address<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1);
        assert!(v0 == @0x2e041f3fd93646dcc877f783c1f2b7fa62d30271bdef1f21ef002cebf857bded, 21);
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg1);
        assert!(v1 > 0, 10);
        assert!(arg2 > 0 && arg2 <= 20000, 21);
        let v2 = arg0.pool_count;
        let v3 = PoolCfg{
            pool_obj     : v0,
            tick_spacing : v1,
            active       : true,
            max_ticks    : arg2,
        };
        0x2::table::add<u64, PoolCfg>(&mut arg0.pools, v2, v3);
        let v4 = PoolStat{
            deployed   : 0,
            pos_id     : 0x2::object::id_from_address(@0x0),
            tick_lower : 0,
            tick_upper : 0,
        };
        0x2::table::add<u64, PoolStat>(&mut arg0.stats, v2, v4);
        0x2::table::add<address, u64>(&mut arg0.pool_index, v0, v2);
        arg0.pool_count = v2 + 1;
        let v5 = PoolAdded{
            idx          : v2,
            pool         : v0,
            tick_spacing : v1,
        };
        0x2::event::emit<PoolAdded>(v5);
    }

    public fun add_pool<T0, T1>(arg0: &AdminCap, arg1: &mut Vault, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u32, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg4);
        let v0 = 0x2::object::id_address<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2);
        assert!(!0x2::table::contains<address, u64>(&arg1.pool_index, v0), 5);
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg2);
        assert!(v1 > 0, 10);
        assert!(arg3 > 0 && arg3 <= 20000, 21);
        let v2 = arg1.pool_count;
        let v3 = PoolCfg{
            pool_obj     : v0,
            tick_spacing : v1,
            active       : true,
            max_ticks    : arg3,
        };
        0x2::table::add<u64, PoolCfg>(&mut arg1.pools, v2, v3);
        let v4 = PoolStat{
            deployed   : 0,
            pos_id     : 0x2::object::id_from_address(@0x0),
            tick_lower : 0,
            tick_upper : 0,
        };
        0x2::table::add<u64, PoolStat>(&mut arg1.stats, v2, v4);
        0x2::table::add<address, u64>(&mut arg1.pool_index, v0, v2);
        arg1.pool_count = v2 + 1;
        let v5 = PoolAdded{
            idx          : v2,
            pool         : v0,
            tick_spacing : v1,
        };
        0x2::event::emit<PoolAdded>(v5);
    }

    public fun append<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut Vault, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert_keeper(arg2, arg7);
        assert!(!arg2.paused, 3);
        assert!(0x2::table::contains<u64, PoolStat>(&arg2.stats, arg3), 4);
        assert!(arg4 > 0 && arg4 <= arg2.total_cash, 9);
        let v0 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3).pos_id;
        assert!(0x2::object::id_to_address(&v0) != @0x0, 4);
        let v1 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3).tick_lower;
        let v2 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3).tick_upper;
        let v3 = cash_take<T1>(arg2, arg4, arg7);
        let (v4, v5) = append_anchor_is_b<T0, T1>(arg0, arg1, arg2, v0, v1, v2, v3, arg5, arg6, arg7);
        let v6 = v4;
        let v7 = 0x2::coin::value<T1>(&v6);
        let (v8, v9) = swap_back_to_cash<T0, T1>(arg0, arg1, v5, arg6, arg7);
        let v10 = v8;
        let v11 = 0x2::coin::value<T1>(&v10);
        cash_join<T1>(arg2, 0x2::coin::into_balance<T1>(v6));
        cash_join<T1>(arg2, 0x2::coin::into_balance<T1>(v10));
        arg2.total_cash = arg2.total_cash + v7 + v11;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v9, arg2.binance);
        let v12 = 0x2::table::borrow_mut<u64, PoolStat>(&mut arg2.stats, arg3);
        v12.deployed = v12.deployed + arg4 - v7 - v11;
        arg2.total_deployed = arg2.total_deployed + arg4 - v7 - v11;
        let v13 = Appended{
            idx    : arg3,
            sui_in : arg4 - v7 - v11,
        };
        0x2::event::emit<Appended>(v13);
    }

    public fun append_anchor_is_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut Vault, arg3: 0x2::object::ID, arg4: u32, arg5: u32, arg6: 0x2::coin::Coin<T1>, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, 0x2::coin::Coin<T0>) {
        let v0 = 0x2::dynamic_object_field::remove<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, arg3);
        let v1 = 0x2::coin::value<T1>(&arg6);
        let v2 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg4);
        let v3 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg5);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let (v6, _) = plan_split(v2, v3, v4, v5, v1, true);
        let v8 = v6 + v6 / 200;
        let v9 = v8;
        let v10 = v1 - v1 / 20;
        if (v8 > v10) {
            v9 = v10;
        };
        let v11 = 0x2::coin::into_balance<T1>(arg6);
        let v12 = 0x2::balance::value<T1>(&v11);
        let v13 = if (v9 < v12) {
            v12 - v9
        } else {
            0
        };
        let v14 = if (v12 >= v13) {
            0x2::balance::split<T1>(&mut v11, v12 - v13)
        } else {
            0x2::balance::zero<T1>()
        };
        let v15 = v14;
        let (v16, v17) = if (0x2::balance::value<T1>(&v15) > 0) {
            let v18 = 0x2::coin::from_balance<T1>(v15, arg9);
            let (v19, v20) = swap_b_to_a<T0, T1>(arg0, arg1, v18, 0x2::coin::value<T1>(&v18), arg7, arg8, arg9);
            (0x2::coin::into_balance<T0>(v19), 0x2::coin::into_balance<T1>(v20))
        } else {
            (0x2::balance::zero<T0>(), v15)
        };
        let v21 = v16;
        0x2::balance::join<T1>(&mut v11, v17);
        let v22 = 0x2::balance::value<T0>(&v21);
        let v23 = 0x2::balance::value<T1>(&v11);
        let v24 = if (v22 == 0) {
            0
        } else {
            let (v25, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v4, v5, v22, true);
            v25
        };
        let v28 = if (v23 == 0) {
            0
        } else {
            let (v29, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v4, v5, v23, false);
            v29
        };
        let v32 = if (v24 < v28) {
            v24
        } else {
            v28
        };
        assert!(v32 > 0, 16);
        let v33 = v32;
        let v34 = 0;
        let (v35, v36) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_amount_by_liquidity(v2, v3, v4, v5, v32, true);
        let v37 = v36;
        let v38 = v35;
        while ((v38 > v22 || v37 > v23) && v33 > 0) {
            let v39 = v33 - v33 / 1000 - 1;
            v33 = v39;
            let (v40, v41) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_amount_by_liquidity(v2, v3, v4, v5, v39, true);
            v38 = v40;
            v37 = v41;
            let v42 = v34 + 1;
            v34 = v42;
            assert!(v42 < 2000, 16);
        };
        let v43 = v33 - v33 / 1000;
        v33 = v43;
        if (v43 == 0) {
            v33 = 1;
        };
        let v44 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg0, arg1, &mut v0, v33, arg8);
        let (v45, v46) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v44);
        let v47 = &mut v21;
        let v48 = &mut v11;
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg0, arg1, take_exact<T0>(v47, v45), take_exact<T1>(v48, v46), v44);
        0x2::dynamic_object_field::add<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, arg3, v0);
        (0x2::coin::from_balance<T1>(v11, arg9), 0x2::coin::from_balance<T0>(v21, arg9))
    }

    fun assert_admin_cap(arg0: &AdminCap, arg1: &Vault, arg2: &0x2::tx_context::TxContext) {
        assert_owner(arg1, arg2);
    }

    fun assert_keeper(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.keeper || v0 == arg0.owner, 2);
    }

    fun assert_owner(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
    }

    fun b_to_a(arg0: u64, arg1: u128) : u64 {
        (((arg0 as u128) * 4294967296 / (arg1 >> 32) * 4294967296 / (arg1 >> 32)) as u64)
    }

    public fun binance_of(arg0: &Vault) : address {
        arg0.binance
    }

    public fun build<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut Vault, arg3: u64, arg4: u64, arg5: u32, arg6: u32, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert_keeper(arg2, arg9);
        assert!(!arg2.paused, 3);
        assert!(0x2::table::contains<u64, PoolCfg>(&arg2.pools, arg3), 4);
        assert!(0x2::table::borrow<u64, PoolCfg>(&arg2.pools, arg3).active, 4);
        let v0 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3);
        assert!(v0.deployed == 0, 5);
        assert!(0x2::object::id_to_address(&v0.pos_id) == @0x0, 5);
        assert!(arg4 > 0 && arg4 <= arg2.total_cash, 9);
        check_range<T0, T1>(arg2, arg3, arg1, arg5, arg6);
        let v1 = cash_take<T1>(arg2, arg4, arg9);
        let (v2, v3, v4) = build_lp_anchor_is_b<T0, T1>(arg0, arg1, v1, arg5, arg6, arg7, arg8, arg9);
        let v5 = v4;
        let v6 = v2;
        let v7 = 0x2::coin::value<T1>(&v5);
        let (v8, v9) = swap_back_to_cash<T0, T1>(arg0, arg1, v3, arg8, arg9);
        let v10 = v8;
        let v11 = 0x2::coin::value<T1>(&v10);
        cash_join<T1>(arg2, 0x2::coin::into_balance<T1>(v5));
        cash_join<T1>(arg2, 0x2::coin::into_balance<T1>(v10));
        arg2.total_cash = arg2.total_cash + v7 + v11;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v9, arg2.binance);
        let v12 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v6);
        0x2::dynamic_object_field::add<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v12, v6);
        let v13 = 0x2::table::borrow_mut<u64, PoolStat>(&mut arg2.stats, arg3);
        v13.pos_id = v12;
        v13.deployed = arg4 - v7 - v11;
        v13.tick_lower = arg5;
        v13.tick_upper = arg6;
        arg2.total_deployed = arg2.total_deployed + arg4 - v7 - v11;
        let v14 = Built{
            idx        : arg3,
            pos_id     : v12,
            sui_in     : arg4 - v7 - v11,
            tick_lower : arg5,
            tick_upper : arg6,
        };
        0x2::event::emit<Built>(v14);
    }

    public fun build_lp_anchor_is_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T1>, arg3: u32, arg4: u32, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg0, arg1, arg3, arg4, arg7);
        let v1 = 0x2::coin::value<T1>(&arg2);
        let v2 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg3);
        let v3 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg4);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let (v6, _) = plan_split(v2, v3, v4, v5, v1, true);
        let v8 = v6 + v6 / 200;
        let v9 = v8;
        let v10 = v1 - v1 / 20;
        if (v8 > v10) {
            v9 = v10;
        };
        let v11 = 0x2::coin::into_balance<T1>(arg2);
        let v12 = 0x2::balance::value<T1>(&v11);
        let v13 = if (v9 < v12) {
            v12 - v9
        } else {
            0
        };
        let v14 = if (v12 >= v13) {
            0x2::balance::split<T1>(&mut v11, v12 - v13)
        } else {
            0x2::balance::zero<T1>()
        };
        let v15 = v14;
        let (v16, v17) = if (0x2::balance::value<T1>(&v15) > 0) {
            let v18 = 0x2::coin::from_balance<T1>(v15, arg7);
            let (v19, v20) = swap_b_to_a<T0, T1>(arg0, arg1, v18, 0x2::coin::value<T1>(&v18), arg5, arg6, arg7);
            (0x2::coin::into_balance<T0>(v19), 0x2::coin::into_balance<T1>(v20))
        } else {
            (0x2::balance::zero<T0>(), v15)
        };
        let v21 = v16;
        0x2::balance::join<T1>(&mut v11, v17);
        let v22 = 0x2::balance::value<T0>(&v21);
        let v23 = 0x2::balance::value<T1>(&v11);
        let v24 = if (v22 == 0) {
            0
        } else {
            let (v25, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v4, v5, v22, true);
            v25
        };
        let v28 = if (v23 == 0) {
            0
        } else {
            let (v29, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v4, v5, v23, false);
            v29
        };
        let v32 = if (v24 < v28) {
            v24
        } else {
            v28
        };
        assert!(v32 > 0, 16);
        let v33 = v32;
        let v34 = 0;
        let (v35, v36) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_amount_by_liquidity(v2, v3, v4, v5, v32, true);
        let v37 = v36;
        let v38 = v35;
        while ((v38 > v22 || v37 > v23) && v33 > 0) {
            let v39 = v33 - v33 / 1000 - 1;
            v33 = v39;
            let (v40, v41) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_amount_by_liquidity(v2, v3, v4, v5, v39, true);
            v38 = v40;
            v37 = v41;
            let v42 = v34 + 1;
            v34 = v42;
            assert!(v42 < 2000, 16);
        };
        let v43 = v33 - v33 / 1000;
        v33 = v43;
        if (v43 == 0) {
            v33 = 1;
        };
        let v44 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg0, arg1, &mut v0, v33, arg6);
        let (v45, v46) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v44);
        let v47 = &mut v21;
        let v48 = &mut v11;
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg0, arg1, take_exact<T0>(v47, v45), take_exact<T1>(v48, v46), v44);
        (v0, 0x2::coin::from_balance<T0>(v21, arg7), 0x2::coin::from_balance<T1>(v11, arg7))
    }

    fun cash_join<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        let v0 = cash_key();
        if (0x2::dynamic_field::exists_with_type<vector<u8>, 0x2::balance::Balance<T0>>(&arg0.id, v0)) {
            0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<vector<u8>, 0x2::balance::Balance<T0>>(&mut arg0.id, v0), arg1);
        } else {
            0x2::dynamic_field::add<vector<u8>, 0x2::balance::Balance<T0>>(&mut arg0.id, v0, arg1);
        };
    }

    fun cash_key() : vector<u8> {
        b"cash_sui"
    }

    fun cash_take<T0>(arg0: &mut Vault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = cash_key();
        assert!(0x2::dynamic_field::exists_with_type<vector<u8>, 0x2::balance::Balance<T0>>(&arg0.id, v0), 9);
        assert!(arg0.total_cash >= arg1, 9);
        arg0.total_cash = arg0.total_cash - arg1;
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(0x2::dynamic_field::borrow_mut<vector<u8>, 0x2::balance::Balance<T0>>(&mut arg0.id, v0), arg1), arg2)
    }

    fun check_range<T0, T1>(arg0: &Vault, arg1: u64, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u32, arg4: u32) {
        let v0 = *0x2::table::borrow<u64, PoolCfg>(&arg0.pools, arg1);
        let v1 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg3);
        let v2 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg4);
        let v3 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v0.tick_spacing);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::eq(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::mod(v1, v3), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::zero()), 10);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::eq(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::mod(v2, v3), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::zero()), 10);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gte(v1, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::neg_from(443636)), 21);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lte(v2, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(443636)), 21);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v1, v2), 21);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg2);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v1, v4) && 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gt(v2, v4), 21);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::abs_u32(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(v2, v1)) / 2 <= v0.max_ticks, 21);
    }

    public fun deposit<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_keeper(arg0, arg2);
        assert!(!arg0.paused, 3);
        let v0 = 0x2::coin::value<T0>(&arg1);
        arg0.total_cash = arg0.total_cash + v0;
        cash_join<T0>(arg0, 0x2::coin::into_balance<T0>(arg1));
        let v1 = Deposited{
            from   : 0x2::tx_context::sender(arg2),
            amount : v0,
            cash   : arg0.total_cash,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun harvest<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut Vault, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_keeper(arg2, arg6);
        assert!(!arg2.paused, 3);
        assert!(0x2::table::contains<u64, PoolStat>(&arg2.stats, arg3), 4);
        let v0 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3).pos_id;
        assert!(0x2::object::id_to_address(&v0) != @0x0, 4);
        let v1 = 0x2::dynamic_object_field::remove<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v0);
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg0, arg1, &v1, true);
        let v4 = v3;
        let v5 = v2;
        0x2::dynamic_object_field::add<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v0, v1);
        let v6 = 0x2::balance::value<T1>(&v4);
        if (v6 > 0) {
            let v7 = 0x2::coin::from_balance<T1>(v4, arg6);
            let (v8, v9) = swap_b_to_a<T0, T1>(arg0, arg1, v7, v6, arg4, arg5, arg6);
            let v10 = v9;
            0x2::balance::join<T0>(&mut v5, 0x2::coin::into_balance<T0>(v8));
            cash_join<T1>(arg2, 0x2::coin::into_balance<T1>(v10));
            arg2.total_cash = arg2.total_cash + 0x2::coin::value<T1>(&v10);
        } else {
            cash_join<T1>(arg2, v4);
        };
        let v11 = 0x2::balance::value<T0>(&v5);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v5, arg6), arg2.binance);
        arg2.harvested_cetus = arg2.harvested_cetus + v11;
        let v12 = Harvested{
            idx              : arg3,
            sui_in           : v6,
            cetus_to_binance : v11,
        };
        0x2::event::emit<Harvested>(v12);
    }

    public fun harvested_cetus(arg0: &Vault) : u64 {
        arg0.harvested_cetus
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, @0xff09f0f30d63076fce3ea198a26fa252aad6307946dde69b9a602ffc7f11e5a5);
        let v1 = Vault{
            id              : 0x2::object::new(arg0),
            owner           : @0xff09f0f30d63076fce3ea198a26fa252aad6307946dde69b9a602ffc7f11e5a5,
            keeper          : 0x2::tx_context::sender(arg0),
            binance         : @0x27c00f8061ab75367678f8b9b0cc1b90fa40207bc50699b9d69e019e9eacc84b,
            paused          : false,
            total_cash      : 0,
            total_deployed  : 0,
            pools           : 0x2::table::new<u64, PoolCfg>(arg0),
            stats           : 0x2::table::new<u64, PoolStat>(arg0),
            pool_index      : 0x2::table::new<address, u64>(arg0),
            pool_count      : 0,
            harvested_cetus : 0,
            redeemed_cetus  : 0,
            redeemed_sui    : 0,
        };
        0x2::transfer::share_object<Vault>(v1);
    }

    public fun is_paused(arg0: &Vault) : bool {
        arg0.paused
    }

    public fun keeper_of(arg0: &Vault) : address {
        arg0.keeper
    }

    public fun owner_of(arg0: &Vault) : address {
        arg0.owner
    }

    fun plan_split(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg2: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg3: u128, arg4: u64, arg5: bool) : (u64, u64) {
        if (arg4 == 0) {
            return (0, 0)
        };
        let (v0, v1, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(arg0, arg1, arg2, arg3, arg4, !arg5);
        let v3 = if (arg5) {
            a_to_b(v1, arg3)
        } else {
            b_to_a(v1, arg3)
        };
        let v4 = (v3 as u128) + (arg4 as u128);
        let v5 = if (v4 == 0) {
            0
        } else {
            v0 * (arg4 as u128) / v4
        };
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_amount_by_liquidity(arg0, arg1, arg2, arg3, v5, true);
        let v8 = if (arg5) {
            v6
        } else {
            v7
        };
        let v9 = if (arg5) {
            a_to_b(v8, arg3)
        } else {
            b_to_a(v8, arg3)
        };
        let v10 = if (arg4 >= v9) {
            arg4 - v9
        } else {
            0
        };
        (v9, v10)
    }

    public fun pool_addr(arg0: &Vault, arg1: u64) : address {
        0x2::table::borrow<u64, PoolCfg>(&arg0.pools, arg1).pool_obj
    }

    public fun pool_count(arg0: &Vault) : u64 {
        arg0.pool_count
    }

    public fun pool_deployed(arg0: &Vault, arg1: u64) : u64 {
        0x2::table::borrow<u64, PoolStat>(&arg0.stats, arg1).deployed
    }

    public fun pool_lower(arg0: &Vault, arg1: u64) : u32 {
        0x2::table::borrow<u64, PoolStat>(&arg0.stats, arg1).tick_lower
    }

    public fun pool_max_ticks(arg0: &Vault, arg1: u64) : u32 {
        0x2::table::borrow<u64, PoolCfg>(&arg0.pools, arg1).max_ticks
    }

    public fun pool_pos(arg0: &Vault, arg1: u64) : 0x2::object::ID {
        0x2::table::borrow<u64, PoolStat>(&arg0.stats, arg1).pos_id
    }

    public fun pool_tick_spacing(arg0: &Vault, arg1: u64) : u32 {
        0x2::table::borrow<u64, PoolCfg>(&arg0.pools, arg1).tick_spacing
    }

    public fun pool_upper(arg0: &Vault, arg1: u64) : u32 {
        0x2::table::borrow<u64, PoolStat>(&arg0.stats, arg1).tick_upper
    }

    public fun redeem<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut Vault, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert_keeper(arg2, arg7);
        assert!(!arg2.paused, 3);
        assert!(0x2::table::contains<u64, PoolStat>(&arg2.stats, arg3), 4);
        assert!(arg4 > 0 && arg4 <= 10000, 11);
        let v0 = 0x2::table::borrow<u64, PoolStat>(&arg2.stats, arg3).pos_id;
        assert!(0x2::object::id_to_address(&v0) != @0x0, 4);
        let v1 = 0x2::dynamic_object_field::remove<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v0);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&v1) * (arg4 as u128) / (10000 as u128);
        assert!(v2 > 0, 18);
        let (v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg0, arg1, &mut v1, v2, arg6);
        let v5 = v4;
        let v6 = v3;
        let v7 = arg4 == 10000;
        if (v7) {
            let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg0, arg1, &v1, true);
            0x2::balance::join<T0>(&mut v6, v8);
            0x2::balance::join<T1>(&mut v5, v9);
            0x2::dynamic_object_field::add<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v0, v1);
        } else {
            0x2::dynamic_object_field::add<0x2::object::ID, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg2.id, v0, v1);
        };
        let v10 = arg2.total_cash * arg4 / 10000;
        if (v10 > 0) {
            let v11 = cash_take<T1>(arg2, v10, arg7);
            0x2::balance::join<T1>(&mut v5, 0x2::coin::into_balance<T1>(v11));
        };
        let v12 = 0x2::balance::value<T0>(&v6);
        if (v12 > 0) {
            let v13 = 0x2::coin::from_balance<T0>(v6, arg7);
            let (v14, v15) = swap_a_to_b<T0, T1>(arg0, arg1, v13, v12, arg5, arg6, arg7);
            0x2::balance::join<T1>(&mut v5, 0x2::coin::into_balance<T1>(v14));
            let (v16, v17) = swap_back_to_cash<T0, T1>(arg0, arg1, v15, arg6, arg7);
            0x2::balance::join<T1>(&mut v5, 0x2::coin::into_balance<T1>(v16));
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v17, arg2.binance);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v6, arg7), arg2.binance);
        };
        let v18 = 0x2::balance::value<T1>(&v5);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v5, arg7), arg2.binance);
        let v19 = 0x2::table::borrow_mut<u64, PoolStat>(&mut arg2.stats, arg3);
        let v20 = v19.deployed * arg4 / 10000;
        v19.deployed = v19.deployed - v20;
        if (v7) {
            v19.pos_id = 0x2::object::id_from_address(@0x0);
            v19.tick_lower = 0;
            v19.tick_upper = 0;
        };
        if (arg2.total_deployed >= v20) {
            arg2.total_deployed = arg2.total_deployed - v20;
        } else {
            arg2.total_deployed = 0;
        };
        arg2.redeemed_cetus = arg2.redeemed_cetus + v12;
        arg2.redeemed_sui = arg2.redeemed_sui + v18;
        let v21 = Redeemed{
            idx            : arg3,
            ratio_bps      : arg4,
            cetus_in       : v12,
            sui_to_binance : v18,
        };
        0x2::event::emit<Redeemed>(v21);
    }

    public fun redeemed_cetus(arg0: &Vault) : u64 {
        arg0.redeemed_cetus
    }

    public fun redeemed_sui(arg0: &Vault) : u64 {
        arg0.redeemed_sui
    }

    public fun remove_pool(arg0: &AdminCap, arg1: &mut Vault, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg3);
        assert!(0x2::table::contains<u64, PoolCfg>(&arg1.pools, arg2), 4);
        0x2::table::borrow_mut<u64, PoolCfg>(&mut arg1.pools, arg2).active = false;
        let v0 = PoolRemoved{idx: arg2};
        0x2::event::emit<PoolRemoved>(v0);
    }

    public fun set_binance(arg0: &AdminCap, arg1: &mut Vault, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg3);
        arg1.binance = arg2;
        let v0 = BinanceChanged{
            prev : arg1.binance,
            next : arg2,
        };
        0x2::event::emit<BinanceChanged>(v0);
    }

    public fun set_keeper(arg0: &AdminCap, arg1: &mut Vault, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg3);
        arg1.keeper = arg2;
        let v0 = KeeperChanged{
            prev : arg1.keeper,
            next : arg2,
        };
        0x2::event::emit<KeeperChanged>(v0);
    }

    public fun set_max_ticks(arg0: &AdminCap, arg1: &mut Vault, arg2: u64, arg3: u32, arg4: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg4);
        assert!(0x2::table::contains<u64, PoolCfg>(&arg1.pools, arg2), 4);
        assert!(arg3 > 0 && arg3 <= 20000, 21);
        0x2::table::borrow_mut<u64, PoolCfg>(&mut arg1.pools, arg2).max_ticks = arg3;
        let v0 = MaxTicksSet{
            idx       : arg2,
            max_ticks : arg3,
        };
        0x2::event::emit<MaxTicksSet>(v0);
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Vault, arg2: bool, arg3: &0x2::tx_context::TxContext) {
        assert_admin_cap(arg0, arg1, arg3);
        arg1.paused = arg2;
        let v0 = PausedSet{paused: arg2};
        0x2::event::emit<PausedSet>(v0);
    }

    public fun swap_a_to_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, 0x2::coin::Coin<T0>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, arg3, 4295048016, arg5);
        let v3 = 0x2::coin::from_balance<T1>(v1, arg6);
        assert!(0x2::coin::value<T1>(&v3) >= arg4, 15);
        let v4 = 0x2::coin::into_balance<T0>(arg2);
        0x2::balance::join<T0>(&mut v4, v0);
        assert!(0x2::balance::value<T0>(&v4) >= arg3, 16);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut v4, arg3), 0x2::balance::zero<T1>(), v2);
        (v3, 0x2::coin::from_balance<T0>(v4, arg6))
    }

    public fun swap_b_to_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, arg3, 79226673515401279992447579055, arg5);
        let v3 = 0x2::coin::from_balance<T0>(v0, arg6);
        assert!(0x2::coin::value<T0>(&v3) >= arg4, 15);
        let v4 = 0x2::coin::into_balance<T1>(arg2);
        0x2::balance::join<T1>(&mut v4, v1);
        assert!(0x2::balance::value<T1>(&v4) >= arg3, 16);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v4, arg3), v2);
        (v3, 0x2::coin::from_balance<T1>(v4, arg6))
    }

    fun swap_back_to_cash<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, 0x2::coin::Coin<T0>) {
        let v0 = 0x2::coin::value<T0>(&arg2);
        if (v0 < 1000) {
            (0x2::coin::zero<T1>(arg4), arg2)
        } else {
            swap_a_to_b<T0, T1>(arg0, arg1, arg2, v0, 0, arg3, arg4)
        }
    }

    fun take_exact<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 16);
        0x2::balance::split<T0>(arg0, arg1)
    }

    public fun total_cash(arg0: &Vault) : u64 {
        arg0.total_cash
    }

    public fun total_deployed(arg0: &Vault) : u64 {
        arg0.total_deployed
    }

    // decompiled from Move bytecode v7
}

