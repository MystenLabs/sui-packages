module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::liquidity_lock {
    struct LiquidityLock has key {
        id: 0x2::object::UID,
        version: u64,
        pools: 0x2::table::Table<0x2::object::ID, PoolRecord>,
        pool_ids: vector<0x2::object::ID>,
        last_compound_ms: u64,
    }

    struct PoolRecord has store {
        quote_type: 0x1::type_name::TypeName,
        ddeok_is_a: bool,
        destination: u8,
        destination_id: 0x2::object::ID,
        count: u64,
        entries: 0x2::table::Table<u64, LockedEntry>,
    }

    struct LockedEntry has copy, drop, store {
        position_id: 0x2::object::ID,
        proof_id: 0x2::object::ID,
    }

    struct LiquidityLockCreated has copy, drop {
        lock_id: 0x2::object::ID,
    }

    struct PoolRegistered has copy, drop {
        pool_id: 0x2::object::ID,
        quote_type: 0x1::type_name::TypeName,
        vault_id: 0x2::object::ID,
        ddeok_is_a: bool,
    }

    struct PositionLocked has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        proof_id: 0x2::object::ID,
        liquidity: u128,
        sender: address,
    }

    struct FeesCollected has copy, drop {
        pool_id: 0x2::object::ID,
        proofs: u64,
        quote_amount: u64,
        ddeok_amount: u64,
    }

    struct Compounded has copy, drop {
        pool_id: 0x2::object::ID,
        quote_in: u64,
        ddeok_received: u64,
        quote_added: u64,
        ddeok_added: u64,
        sqrt_price_before: u128,
        sqrt_price_after: u128,
        position_id: 0x2::object::ID,
        proof_id: 0x2::object::ID,
    }

    public(friend) fun assert_version(arg0: &LiquidityLock) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    fun add_all_that_fits<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: &mut 0x2::balance::Balance<T0>, arg4: &mut 0x2::balance::Balance<T1>, arg5: &0x2::clock::Clock) : (u64, u64) {
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1);
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(arg2);
        let v4 = 0x2::balance::value<T0>(arg3);
        let v5 = 0x2::balance::value<T1>(arg4);
        let (v6, v7, v8) = if (v4 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v1, v0, v4, true)
        } else {
            (0, 0, 0)
        };
        let (v9, v10, v11) = if (v5 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_liquidity_from_amount(v2, v3, v1, v0, v5, false)
        } else {
            (0, 0, 0)
        };
        let v12 = choose_fix_a(v4, v5, v6, v7, v8, v9, v10, v11);
        let v13 = if (v12) {
            v4
        } else {
            v5
        };
        let v14 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg0, arg1, arg2, v13, v12, arg5);
        let (v15, v16) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v14);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(arg3, v15), 0x2::balance::split<T1>(arg4, v16), v14);
        (v15, v16)
    }

    fun burn_and_store(arg0: &mut LiquidityLock, arg1: &mut 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg2: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(&arg2);
        assert!(is_full_range_bits(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(v0), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(v1)), 13906837498649051152);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg2);
        assert!(v2 > 0, 13906837507239116818);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg2);
        let v4 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg2);
        let v5 = 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::burn_lp_v2(arg1, arg2, arg3);
        let v6 = 0x2::object::id<0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::CetusLPBurnProof>(&v5);
        0x2::dynamic_object_field::add<0x2::object::ID, 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::CetusLPBurnProof>(&mut arg0.id, v6, v5);
        let v7 = 0x2::table::borrow_mut<0x2::object::ID, PoolRecord>(&mut arg0.pools, v3);
        let v8 = LockedEntry{
            position_id : v4,
            proof_id    : v6,
        };
        0x2::table::add<u64, LockedEntry>(&mut v7.entries, v7.count, v8);
        v7.count = v7.count + 1;
        let v9 = PositionLocked{
            pool_id     : v3,
            position_id : v4,
            proof_id    : v6,
            liquidity   : v2,
            sender      : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<PositionLocked>(v9);
        v6
    }

    fun check_cooldown_and_amount(arg0: &LiquidityLock, arg1: u64, arg2: &0x2::clock::Clock) {
        assert!(cooldown_elapsed(arg0.last_compound_ms, 0x2::clock::timestamp_ms(arg2)), 13906837215181471764);
        assert!(arg1 >= 2, 13906837219476570134);
    }

    fun check_record<T0>(arg0: &LiquidityLock, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: bool) {
        let v0 = record(arg0, arg1);
        assert!(v0.quote_type == 0x1::type_name::with_defining_ids<T0>(), 13906836991842779150);
        assert!(v0.destination == 0, 13906836996138926112);
        assert!(v0.destination_id == arg2, 13906837000432582668);
        assert!(v0.ddeok_is_a == arg3, 13906837004728991778);
    }

    public(friend) fun choose_fix_a(arg0: u64, arg1: u64, arg2: u128, arg3: u64, arg4: u64, arg5: u128, arg6: u64, arg7: u64) : bool {
        let v0 = if (arg2 > 0) {
            if (arg3 <= arg0) {
                arg4 <= arg1
            } else {
                false
            }
        } else {
            false
        };
        let v1 = if (arg5 > 0) {
            if (arg6 <= arg0) {
                arg7 <= arg1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0 || v1, 13906836480742457370);
        v0 && v1 && arg2 >= arg5 || v0
    }

    public fun collect_fees<T0>(arg0: &mut LiquidityLock, arg1: &0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg4: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg5: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::assert_version(arg4);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_version<T0>(arg5);
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>>(arg3);
        check_record<T0>(arg0, v0, 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg5), false);
        let (v1, v2) = collect_range<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg0, arg1, arg2, arg3, arg6, arg7, arg8);
        route_fees<T0>(arg4, arg5, v0, arg7, v1, v2);
    }

    public fun collect_fees_ddeok_a<T0>(arg0: &mut LiquidityLock, arg1: &0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>, arg4: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg5: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::assert_version(arg4);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_version<T0>(arg5);
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>>(arg3);
        check_record<T0>(arg0, v0, 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg5), true);
        let (v1, v2) = collect_range<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg0, arg1, arg2, arg3, arg6, arg7, arg8);
        route_fees<T0>(arg4, arg5, v0, arg7, v2, v1);
    }

    fun collect_range<T0, T1>(arg0: &mut LiquidityLock, arg1: &0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3);
        assert!(arg5 > 0 && arg4 + arg5 <= 0x2::table::borrow<0x2::object::ID, PoolRecord>(&arg0.pools, v0).count, 13906837069153107996);
        let v1 = 0x2::balance::zero<T0>();
        let v2 = 0x2::balance::zero<T1>();
        while (arg4 < arg4 + arg5) {
            let (v3, v4) = 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::collect_fee<T0, T1>(arg1, arg2, arg3, 0x2::dynamic_object_field::borrow_mut<0x2::object::ID, 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::CetusLPBurnProof>(&mut arg0.id, 0x2::table::borrow<u64, LockedEntry>(&0x2::table::borrow<0x2::object::ID, PoolRecord>(&arg0.pools, v0).entries, arg4).proof_id), arg6);
            0x2::balance::join<T0>(&mut v1, 0x2::coin::into_balance<T0>(v3));
            0x2::balance::join<T1>(&mut v2, 0x2::coin::into_balance<T1>(v4));
            arg4 = arg4 + 1;
        };
        (v1, v2)
    }

    public fun compound<T0>(arg0: &mut LiquidityLock, arg1: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::KeeperCap, arg2: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg5: &mut 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_version<T0>(arg2);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_keeper<T0>(arg1, arg2);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg4) == 200, 13906835703353638942);
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>>(arg4);
        check_record<T0>(arg0, v0, 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg2), false);
        check_cooldown_and_amount(arg0, arg6, arg8);
        let v1 = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::withdraw_quote<T0>(arg2, arg6);
        let v2 = open_full_range<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg3, arg4, arg9);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg4);
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg3, arg4, true, true, arg6 / 2, sqrt_price_limit(v3), arg8);
        let v7 = v6;
        let v8 = v5;
        0x2::balance::destroy_zero<T0>(v4);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg3, arg4, 0x2::balance::split<T0>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&v7)), 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(), v7);
        let v9 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&v8);
        assert!(v9 >= arg7, 13906835802137493528);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut v8, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::take_ddeok<T0>(arg2));
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg4);
        let v11 = &mut v2;
        let v12 = &mut v1;
        let v13 = &mut v8;
        let (v14, v15) = add_all_that_fits<T0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg3, arg4, v11, v12, v13, arg8);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::return_leftovers<T0>(arg2, v1, v8);
        let v16 = burn_and_store(arg0, arg5, v2, arg9);
        arg0.last_compound_ms = 0x2::clock::timestamp_ms(arg8);
        let v17 = Compounded{
            pool_id           : v0,
            quote_in          : arg6,
            ddeok_received    : v9,
            quote_added       : v14,
            ddeok_added       : v15,
            sqrt_price_before : v3,
            sqrt_price_after  : v10,
            position_id       : 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v2),
            proof_id          : v16,
        };
        0x2::event::emit<Compounded>(v17);
    }

    public fun compound_ddeok_a<T0>(arg0: &mut LiquidityLock, arg1: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::KeeperCap, arg2: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>, arg5: &mut 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_version<T0>(arg2);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::assert_keeper<T0>(arg1, arg2);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg4) == 200, 13906836012591284254);
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>>(arg4);
        check_record<T0>(arg0, v0, 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg2), true);
        check_cooldown_and_amount(arg0, arg6, arg8);
        let v1 = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::withdraw_quote<T0>(arg2, arg6);
        let v2 = open_full_range<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg3, arg4, arg9);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg4);
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg3, arg4, false, true, arg6 / 2, sqrt_price_limit_up(v3), arg8);
        let v7 = v6;
        let v8 = v4;
        0x2::balance::destroy_zero<T0>(v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg3, arg4, 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(), 0x2::balance::split<T0>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(&v7)), v7);
        let v9 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&v8);
        assert!(v9 >= arg7, 13906836111375138840);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut v8, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::take_ddeok<T0>(arg2));
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg4);
        let v11 = &mut v2;
        let v12 = &mut v8;
        let v13 = &mut v1;
        let (v14, v15) = add_all_that_fits<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>(arg3, arg4, v11, v12, v13, arg8);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::return_leftovers<T0>(arg2, v1, v8);
        let v16 = burn_and_store(arg0, arg5, v2, arg9);
        arg0.last_compound_ms = 0x2::clock::timestamp_ms(arg8);
        let v17 = Compounded{
            pool_id           : v0,
            quote_in          : arg6,
            ddeok_received    : v9,
            quote_added       : v15,
            ddeok_added       : v14,
            sqrt_price_before : v3,
            sqrt_price_after  : v10,
            position_id       : 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&v2),
            proof_id          : v16,
        };
        0x2::event::emit<Compounded>(v17);
    }

    public(friend) fun cooldown_elapsed(arg0: u64, arg1: u64) : bool {
        arg1 >= arg0 + 3600000
    }

    public(friend) fun cooldown_ms() : u64 {
        3600000
    }

    public fun create(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &mut 0x2::tx_context::TxContext) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1);
        let v0 = LiquidityLock{
            id               : 0x2::object::new(arg2),
            version          : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            pools            : 0x2::table::new<0x2::object::ID, PoolRecord>(arg2),
            pool_ids         : 0x1::vector::empty<0x2::object::ID>(),
            last_compound_ms : 0,
        };
        let v1 = 0x2::object::id<LiquidityLock>(&v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::register_liquidity_lock<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1, v1);
        let v2 = LiquidityLockCreated{lock_id: v1};
        0x2::event::emit<LiquidityLockCreated>(v2);
        0x2::transfer::share_object<LiquidityLock>(v0);
    }

    public fun ddeok_is_a(arg0: &LiquidityLock, arg1: 0x2::object::ID) : bool {
        record(arg0, arg1).ddeok_is_a
    }

    public(friend) fun derive_ddeok_is_a<T0>() : bool {
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::is_right_order<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3, T0>()
    }

    public(friend) fun dest_gas_reserve() : u8 {
        1
    }

    public(friend) fun dest_vault() : u8 {
        0
    }

    public fun destination(arg0: &LiquidityLock, arg1: 0x2::object::ID) : u8 {
        record(arg0, arg1).destination
    }

    public fun destination_id(arg0: &LiquidityLock, arg1: 0x2::object::ID) : 0x2::object::ID {
        record(arg0, arg1).destination_id
    }

    public fun entry_position_id(arg0: &LockedEntry) : 0x2::object::ID {
        arg0.position_id
    }

    public fun entry_proof_id(arg0: &LockedEntry) : 0x2::object::ID {
        arg0.proof_id
    }

    public(friend) fun full_range_lower_bits() : u32 {
        4294523696
    }

    public(friend) fun full_range_upper_bits() : u32 {
        443600
    }

    public(friend) fun is_full_range_bits(arg0: u32, arg1: u32) : bool {
        arg0 == 4294523696 && arg1 == 443600
    }

    public fun is_registered(arg0: &LiquidityLock, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, PoolRecord>(&arg0.pools, arg1)
    }

    public fun last_compound_ms(arg0: &LiquidityLock) : u64 {
        arg0.last_compound_ms
    }

    public fun lock_initial_position<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut LiquidityLock, arg2: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg3: &mut 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg4: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg1);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg4);
        if (0x2::table::contains<0x2::object::ID, PoolRecord>(&arg1.pools, v0)) {
            let v1 = 0x2::table::borrow<0x2::object::ID, PoolRecord>(&arg1.pools, v0);
            assert!(v1.quote_type == 0x1::type_name::with_defining_ids<T0>(), 13906835218021285902);
            assert!(v1.destination == 0 && v1.destination_id == 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg2), 13906835222316122124);
        } else {
            register_pool<T0>(arg1, v0, 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>>(arg2), arg5);
        };
        burn_and_store(arg1, arg3, arg4, arg5);
    }

    public fun lock_position<T0>(arg0: &mut LiquidityLock, arg1: &mut 0x12d73de9a6bc3cb658ec9dc0fe7de2662be1cea5c76c092fcc3606048cdbac27::lp_burn::BurnManager, arg2: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg2);
        assert!(0x2::table::contains<0x2::object::ID, PoolRecord>(&arg0.pools, v0), 13906835299625402378);
        assert!(0x2::table::borrow<0x2::object::ID, PoolRecord>(&arg0.pools, v0).quote_type == 0x1::type_name::with_defining_ids<T0>(), 13906835303920631822);
        burn_and_store(arg0, arg1, arg2, arg3);
    }

    public fun locked_count(arg0: &LiquidityLock, arg1: 0x2::object::ID) : u64 {
        record(arg0, arg1).count
    }

    public fun locked_entries(arg0: &LiquidityLock, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : vector<LockedEntry> {
        let v0 = record(arg0, arg1);
        assert!(arg2 + arg3 <= v0.count, 13906836811455070236);
        let v1 = 0x1::vector::empty<LockedEntry>();
        let v2 = 0;
        while (v2 < arg3) {
            0x1::vector::push_back<LockedEntry>(&mut v1, *0x2::table::borrow<u64, LockedEntry>(&v0.entries, arg2 + v2));
            v2 = v2 + 1;
        };
        v1
    }

    public fun locked_entry(arg0: &LiquidityLock, arg1: 0x2::object::ID, arg2: u64) : (0x2::object::ID, 0x2::object::ID) {
        let v0 = record(arg0, arg1);
        assert!(arg2 < v0.count, 13906836755620495388);
        let v1 = *0x2::table::borrow<u64, LockedEntry>(&v0.entries, arg2);
        (v1.position_id, v1.proof_id)
    }

    public fun migrate(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut LiquidityLock) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<LiquidityLock>(arg1), arg1.version);
    }

    fun open_full_range<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position {
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg0, arg1, 4294523696, 443600, arg2)
    }

    public fun pool_ids(arg0: &LiquidityLock) : vector<0x2::object::ID> {
        arg0.pool_ids
    }

    public fun quote_type(arg0: &LiquidityLock, arg1: 0x2::object::ID) : 0x1::type_name::TypeName {
        record(arg0, arg1).quote_type
    }

    fun record(arg0: &LiquidityLock, arg1: 0x2::object::ID) : &PoolRecord {
        assert!(0x2::table::contains<0x2::object::ID, PoolRecord>(&arg0.pools, arg1), 13906836867288465418);
        0x2::table::borrow<0x2::object::ID, PoolRecord>(&arg0.pools, arg1)
    }

    fun register_pool<T0>(arg0: &mut LiquidityLock, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = derive_ddeok_is_a<T0>();
        let v2 = PoolRecord{
            quote_type     : v0,
            ddeok_is_a     : v1,
            destination    : 0,
            destination_id : arg2,
            count          : 0,
            entries        : 0x2::table::new<u64, LockedEntry>(arg3),
        };
        0x2::table::add<0x2::object::ID, PoolRecord>(&mut arg0.pools, arg1, v2);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.pool_ids, arg1);
        let v3 = PoolRegistered{
            pool_id    : arg1,
            quote_type : v0,
            vault_id   : arg2,
            ddeok_is_a : v1,
        };
        0x2::event::emit<PoolRegistered>(v3);
    }

    fun route_fees<T0>(arg0: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::Vault<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>) {
        let v0 = 0x2::balance::value<T0>(&arg4);
        let v1 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg5);
        if (v0 > 0) {
            0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault::deposit_fees<T0>(arg1, arg4);
        } else {
            0x2::balance::destroy_zero<T0>(arg4);
        };
        if (v1 > 0) {
            0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::deposit_fees(arg0, arg5);
        } else {
            0x2::balance::destroy_zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg5);
        };
        let v2 = FeesCollected{
            pool_id      : arg2,
            proofs       : arg3,
            quote_amount : v0,
            ddeok_amount : v1,
        };
        0x2::event::emit<FeesCollected>(v2);
    }

    public(friend) fun sqrt_price_limit(arg0: u128) : u128 {
        let v0 = (1000000000 as u256);
        0x1::u128::max(((((arg0 as u256) * (994987437 as u256) + v0 - 1) / v0) as u128), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price())
    }

    public(friend) fun sqrt_price_limit_up(arg0: u128) : u128 {
        (0x1::u256::min((arg0 as u256) * (1005037815 as u256) / (1000000000 as u256), (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price() as u256)) as u128)
    }

    // decompiled from Move bytecode v7
}

