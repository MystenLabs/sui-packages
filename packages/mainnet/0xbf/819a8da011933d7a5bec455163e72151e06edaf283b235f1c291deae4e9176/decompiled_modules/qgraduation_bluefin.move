module 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation_bluefin {
    struct BluefinQVault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        position: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position,
    }

    struct QuoteGraduatedOnBluefin has copy, drop {
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        quote: 0x1::ascii::String,
        raised: u64,
        pool_quote: u64,
        pool_tokens: u64,
        creator_fee: u64,
        platform_fee: u64,
        caller_reward: u64,
        sqrt_price: u128,
        lower_tick_bits: u32,
        upper_tick_bits: u32,
        burned_tokens: u64,
        season_dust: u64,
    }

    struct BluefinQuoteHarvested has copy, drop {
        vault_id: 0x2::object::ID,
        quote_to_creator: u64,
        quote_to_platform: u64,
        caller_reward: u64,
        tokens_to_creator: u64,
    }

    struct BluefinRewardCollected has copy, drop {
        vault_id: 0x2::object::ID,
        coin: 0x1::ascii::String,
        amount: u64,
        to: address,
    }

    public fun collect_reward<T0, T1, T2>(arg0: &mut BluefinQVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg4));
        if (0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::has_fee_mode_at(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg1))) {
            let v0 = 0x1::type_name::get<T2>();
            assert!(v0 != 0x1::type_name::get<T1>() && v0 != 0x1::type_name::get<T0>(), 1304);
        };
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, T2>(arg5, arg3, arg4, &mut arg0.position);
        let v2 = 0x2::balance::value<T2>(&v1);
        if (v2 == 0) {
            0x2::balance::destroy_zero<T2>(v1);
            return
        };
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1);
        let v4 = BluefinRewardCollected{
            vault_id : 0x2::object::id<BluefinQVault<T0, T1>>(arg0),
            coin     : 0x1::type_name::into_string(0x1::type_name::get<T2>()),
            amount   : v2,
            to       : v3,
        };
        0x2::event::emit<BluefinRewardCollected>(v4);
        0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::from_balance<T2>(v1, arg6), v3);
    }

    public fun liquidity<T0, T1>(arg0: &BluefinQVault<T0, T1>) : u128 {
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&arg0.position)
    }

    fun bounded(arg0: vector<u8>, arg1: u64) : vector<u8> {
        if (0x1::vector::length<u8>(&arg0) <= arg1) {
            arg0
        } else {
            b""
        }
    }

    fun check_vault<T0, T1>(arg0: &BluefinQVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: 0x2::object::ID) {
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1303);
        assert!(arg0.pool_id == arg2, 1303);
    }

    public fun curve_id<T0, T1>(arg0: &BluefinQVault<T0, T1>) : 0x2::object::ID {
        arg0.curve_id
    }

    public fun full_range_tick_bits() : (u32, u32) {
        let v0 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::max_tick());
        let v1 = v0 - v0 % 200;
        (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::neg_from(v1)), v1)
    }

    public fun graduate<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x2::coin_registry::Currency<T1>, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg6: 0x2::coin::Coin<0x2::sui::SUI>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_ready_to_graduate<T0, T1>(arg0), 1301);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::graduates_on_bluefin<T0, T1>(arg0), 1302);
        let (_, v1) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::get_pool_creation_fee_amount<0x2::sui::SUI>(arg5);
        if (0x2::coin::value<0x2::sui::SUI>(&arg6) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg6, 0x2::tx_context::sender(arg8));
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg6);
        };
        let (v2, v3, v4, v5, v6, v7) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::settle_graduation<T0, T1>(arg0, arg2, 50);
        let v8 = v4;
        let v9 = v3;
        let v10 = v2;
        let v11 = 0x2::balance::value<T1>(&v8);
        if (v11 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v8, arg8), 0x2::tx_context::sender(arg8));
        } else {
            0x2::balance::destroy_zero<T1>(v8);
        };
        let v12 = 0x2::balance::value<T1>(&v10);
        let v13 = 0x2::balance::value<T0>(&v9);
        let v14 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::sqrt_price_x64(v13, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v12, 10000 - 1, 10000));
        let v15 = bounded(0x1::string::into_bytes(0x2::coin_registry::symbol<T0>(arg3)), 32);
        let v16 = bounded(0x1::string::into_bytes(0x2::coin_registry::symbol<T1>(arg4)), 32);
        0x1::vector::append<u8>(&mut v15, b"-");
        0x1::vector::append<u8>(&mut v15, v16);
        let v17 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::create_pool_and_get_object<T0, T1, 0x2::sui::SUI>(arg7, arg5, v15, bounded(0x1::string::into_bytes(0x2::coin_registry::icon_url<T0>(arg3)), 2048), v15, 0x2::coin_registry::decimals<T0>(arg3), b"", v16, 0x2::coin_registry::decimals<T1>(arg4), b"", 200, 10000, v14, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg6, v1, arg8)), arg8);
        let (v18, v19) = full_range_tick_bits();
        let v20 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, T1>(arg5, &mut v17, v18, v19, arg8);
        let (_, _, v23, v24) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::add_liquidity_with_fixed_amount<T0, T1>(arg7, arg5, &mut v17, &mut v20, v9, v10, v13, true);
        let v25 = v24;
        let v26 = v23;
        let v27 = 0x2::balance::value<T0>(&v26);
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::burn_balance<T0, T1>(arg0, v26);
        let v28 = 0x2::balance::value<T1>(&v25);
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::deposit_quote_season<T1>(arg2, v25);
        0x2::coin_registry::make_supply_burn_only<T0>(arg3, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_treasury_cap<T0, T1>(arg0));
        let v29 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_metadata_cap<T0, T1>(arg0);
        if (0x1::option::is_some<0x2::coin_registry::MetadataCap<T0>>(&v29)) {
            0x2::coin_registry::delete_metadata_cap<T0>(arg3, 0x1::option::destroy_some<0x2::coin_registry::MetadataCap<T0>>(v29));
        } else {
            0x1::option::destroy_none<0x2::coin_registry::MetadataCap<T0>>(v29);
        };
        let v30 = 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(&v17);
        let v31 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v32 = BluefinQVault<T0, T1>{
            id       : 0x2::object::new(arg8),
            curve_id : v31,
            pool_id  : v30,
            position : v20,
        };
        0x2::transfer::share_object<BluefinQVault<T0, T1>>(v32);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::set_manager<T0, T1>(arg5, &mut v17, @0x528b697707a6c9037f98b64c9cf2e76e550b00041dcbf743429b521cf9d164d8, arg8);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::share_pool_object<T0, T1>(v17);
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::mark_graduated<T0, T1>(arg0);
        let v33 = QuoteGraduatedOnBluefin{
            curve_id        : v31,
            pool_id         : v30,
            vault_id        : 0x2::object::id<BluefinQVault<T0, T1>>(&v32),
            quote           : 0x1::type_name::into_string(0x1::type_name::get<T1>()),
            raised          : v5,
            pool_quote      : v12 - v28,
            pool_tokens     : v13 - v27,
            creator_fee     : v6,
            platform_fee    : v7,
            caller_reward   : v11,
            sqrt_price      : v14,
            lower_tick_bits : v18,
            upper_tick_bits : v19,
            burned_tokens   : v27,
            season_dust     : v28,
        };
        0x2::event::emit<QuoteGraduatedOnBluefin>(v33);
    }

    public fun harvest<T0, T1>(arg0: &mut BluefinQVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg5));
        let (_, _, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_fee<T0, T1>(arg6, arg4, arg5, &mut arg0.position);
        split_fees<T0, T1>(arg0, arg1, arg3, v2, v3, arg7);
    }

    public fun pool_id<T0, T1>(arg0: &BluefinQVault<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    fun split_fees<T0, T1>(arg0: &BluefinQVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T1>(&arg4) - 0x2::balance::value<T1>(&arg4) / 2;
        let v1 = 0x2::balance::split<T1>(&mut arg4, v0);
        let v2 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v0, 1000, 10000);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v1, v2), arg5), 0x2::tx_context::sender(arg5));
        };
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::deposit_quote_platform<T1>(arg2, v1);
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::add_creator_fee<T0, T1>(arg1, arg4);
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::take_platform_tokens<T0>(arg2, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg1), &mut arg3, arg5);
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::split_token_fees<T0, T1>(arg1, arg3);
        let v4 = 0x2::balance::value<T0>(&v3);
        if (v4 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v3, arg5), 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1));
        } else {
            0x2::balance::destroy_zero<T0>(v3);
        };
        let v5 = BluefinQuoteHarvested{
            vault_id          : 0x2::object::id<BluefinQVault<T0, T1>>(arg0),
            quote_to_creator  : 0x2::balance::value<T1>(&arg4),
            quote_to_platform : v0 - v2,
            caller_reward     : v2,
            tokens_to_creator : v4,
        };
        0x2::event::emit<BluefinQuoteHarvested>(v5);
    }

    // decompiled from Move bytecode v7
}

