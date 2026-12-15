module 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::curve_mainnet_3 {
    struct Curve<phantom T0> has key {
        id: 0x2::object::UID,
        creator: address,
        tokens: 0x2::balance::Balance<T0>,
        sui: 0x2::balance::Balance<0x2::sui::SUI>,
        virtual_token: u64,
        status: u8,
        pool_id: 0x1::option::Option<0x2::object::ID>,
        rewards: 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::Vault<T0>,
        burned: u64,
        last_pool_buyback_ms: u64,
        position: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>,
    }

    struct Launched has copy, drop {
        curve_id: 0x2::object::ID,
        coin_type: 0x1::string::String,
        creator: address,
        name: 0x1::string::String,
        symbol: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x1::string::String,
        website: 0x1::string::String,
        twitter: 0x1::string::String,
        telegram: 0x1::string::String,
        timestamp_ms: u64,
        fee_mode: u8,
        fee_bps: u64,
    }

    struct Trade has copy, drop {
        curve_id: 0x2::object::ID,
        trader: address,
        is_buy: bool,
        sui_amount: u64,
        token_amount: u64,
        real_sui: u64,
        virtual_token: u64,
        timestamp_ms: u64,
        fee_amount: u64,
        fee_asset: u8,
    }

    struct Migrated has copy, drop {
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        liquidity: u128,
        timestamp_ms: u64,
    }

    struct Burned has copy, drop {
        curve_id: 0x2::object::ID,
        token_amount: u64,
        sui_spent: u64,
        source: u8,
        total_burned: u64,
        timestamp_ms: u64,
    }

    fun add_existing<T0, T1>(arg0: &mut 0x2::balance::Balance<T0>, arg1: &mut 0x2::balance::Balance<T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg2) == 60, 7);
        let v0 = 0x2::balance::value<T0>(arg0);
        let v1 = 0x2::balance::value<T1>(arg1);
        let v2 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2) as u256);
        assert!(pool_price_compatible(v0, v1, (v2 as u128)), 4);
        let v3 = v2 <= sqrt(((v1 as u256) << 128) / (v0 as u256));
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg3, arg2, 4294523716, 443580, arg5);
        let v5 = if (v3) {
            v0
        } else {
            v1
        };
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg3, arg2, &mut v4, v5, v3, arg4);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v6);
        assert!(v7 <= v0 && v8 <= v1, 5);
        assert!((v7 as u128) * 100 >= (v0 as u128) * 98 && (v8 as u128) * 100 >= (v1 as u128) * 98, 4);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg3, arg2, 0x2::balance::split<T0>(arg0, v7), 0x2::balance::split<T1>(arg1, v8), v6);
        v4
    }

    fun assert_pool<T0, T1, T2>(arg0: &Curve<T0>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>) {
        assert!(arg0.status == 2 && 0x1::option::is_some<0x2::object::ID>(&arg0.pool_id), 6);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg0.pool_id) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>>(arg1), 7);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T1, T2>(arg1) == 60, 7);
    }

    fun assert_ready_to_migrate<T0>(arg0: &Curve<T0>) {
        assert!(arg0.status == 1 && 0x2::balance::value<0x2::sui::SUI>(&arg0.sui) == 3000000000, 6);
        assert!(migration_price_compatible(0x2::balance::value<0x2::sui::SUI>(&arg0.sui), 0x2::balance::value<T0>(&arg0.tokens), arg0.virtual_token), 9);
    }

    fun burn<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: u8, arg5: u64) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg2);
            return
        };
        0x2::coin_registry::burn_balance<T0>(arg1, arg2);
        arg0.burned = arg0.burned + v0;
        let v1 = Burned{
            curve_id     : 0x2::object::id<Curve<T0>>(arg0),
            token_amount : v0,
            sui_spent    : arg3,
            source       : arg4,
            total_burned : arg0.burned,
            timestamp_ms : arg5,
        };
        0x2::event::emit<Burned>(v1);
    }

    public fun buy<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.status == 0, 2);
        assert!(0x2::coin_registry::is_supply_burn_only<T0>(arg1), 8);
        let (v0, v1, v2, v3) = quote_buy(arg0.virtual_token, 0x2::balance::value<0x2::sui::SUI>(&arg0.sui), 0x2::coin::value<0x2::sui::SUI>(&arg2));
        assert!(v3 > 0 && v2 > 0, 3);
        assert!(v3 >= arg3, 4);
        assert!(v3 <= 0x2::balance::value<T0>(&arg0.tokens), 5);
        let v4 = 0x2::object::id<Curve<T0>>(arg0);
        let v5 = 0x2::clock::timestamp_ms(arg4);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.sui, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg2, v2, arg5)));
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::pay<0x2::sui::SUI>(0x2::coin::into_balance<0x2::sui::SUI>(arg2), 0x2::tx_context::sender(arg5), arg5);
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_sui<T0>(&mut arg0.rewards, v4, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg2, v1, arg5)), v5);
        arg0.virtual_token = arg0.virtual_token - v3;
        let v6 = 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.tokens, v3), arg5);
        settle_curve_buyback<T0>(arg0, arg1, arg4);
        if (0x2::balance::value<0x2::sui::SUI>(&arg0.sui) >= 3000000000) {
            arg0.status = 1;
        };
        let v7 = Trade{
            curve_id      : v4,
            trader        : 0x2::tx_context::sender(arg5),
            is_buy        : true,
            sui_amount    : v0,
            token_amount  : v3,
            real_sui      : 0x2::balance::value<0x2::sui::SUI>(&arg0.sui),
            virtual_token : arg0.virtual_token,
            timestamp_ms  : v5,
            fee_amount    : v1,
            fee_asset     : 0,
        };
        0x2::event::emit<Trade>(v7);
        v6
    }

    public fun buyback_cetus_sui_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) {
        assert_pool<T0, 0x2::sui::SUI, T0>(arg0, arg2);
        buyback_cetus_sui_first_impl<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun buyback_cetus_sui_first_impl<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        if (v0 < arg0.last_pool_buyback_ms + 60000) {
            return
        };
        let (v1, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<0x2::sui::SUI, T0>(arg2);
        let v3 = 0x1::u64::min(0x1::u64::min(0x1::u64::min(0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::buyback_balance<T0>(&arg0.rewards), arg5), 5000000000), 0x2::balance::value<0x2::sui::SUI>(v1) / 100);
        if (v3 == 0) {
            return
        };
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<0x2::sui::SUI, T0>(arg2);
        let v5 = 0x1::u128::max((((v4 as u256) * 995 / 1000) as u128), 4295048016 + 1);
        assert!(v5 < v4, 4);
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0x2::sui::SUI, T0>(arg3, arg2, true, true, v3, v5, arg4);
        let v9 = v8;
        let v10 = v7;
        0x2::balance::destroy_zero<0x2::sui::SUI>(v6);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0x2::sui::SUI, T0>(&v9);
        assert!(v11 > 0 && v11 <= v3, 5);
        assert!((0x2::balance::value<T0>(&v10) as u256) >= (v11 as u256) * (v4 as u256) * (v4 as u256) / 340282366920938463463374607431768211456 * 98 / 100, 4);
        assert!(0x2::balance::value<T0>(&v10) >= arg6, 4);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0x2::sui::SUI, T0>(arg3, arg2, 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::take_buyback<T0>(&mut arg0.rewards, v11), 0x2::balance::zero<T0>(), v9);
        arg0.last_pool_buyback_ms = v0;
        burn<T0>(arg0, arg1, v10, v11, 3, v0);
    }

    public fun buyback_cetus_token_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) {
        assert_pool<T0, T0, 0x2::sui::SUI>(arg0, arg2);
        buyback_cetus_token_first_impl<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun buyback_cetus_token_first_impl<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        if (v0 < arg0.last_pool_buyback_ms + 60000) {
            return
        };
        let (_, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, 0x2::sui::SUI>(arg2);
        let v3 = 0x1::u64::min(0x1::u64::min(0x1::u64::min(0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::buyback_balance<T0>(&arg0.rewards), arg5), 5000000000), 0x2::balance::value<0x2::sui::SUI>(v2) / 100);
        if (v3 == 0) {
            return
        };
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, 0x2::sui::SUI>(arg2);
        let v5 = 0x1::u128::min((((v4 as u256) * 1005 / 1000) as u128), 79226673515401279992447579055 - 1);
        assert!(v5 > v4, 4);
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x2::sui::SUI>(arg3, arg2, false, true, v3, v5, arg4);
        let v9 = v8;
        let v10 = v6;
        0x2::balance::destroy_zero<0x2::sui::SUI>(v7);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x2::sui::SUI>(&v9);
        assert!(v11 > 0 && v11 <= v3, 5);
        assert!((0x2::balance::value<T0>(&v10) as u256) >= (v11 as u256) * 340282366920938463463374607431768211456 / (v4 as u256) * (v4 as u256) * 98 / 100, 4);
        assert!(0x2::balance::value<T0>(&v10) >= arg6, 4);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x2::sui::SUI>(arg3, arg2, 0x2::balance::zero<T0>(), 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::take_buyback<T0>(&mut arg0.rewards, v11), v9);
        arg0.last_pool_buyback_ms = v0;
        burn<T0>(arg0, arg1, v10, v11, 3, v0);
    }

    public fun claim_creator<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::claim_creator<T0>(&mut arg0.rewards, 0x2::object::id<Curve<T0>>(arg0), arg1);
    }

    public fun claim_staker<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::StakePosition<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::claim_staker<T0>(&mut arg0.rewards, arg1, 0x2::object::id<Curve<T0>>(arg0), 0x2::clock::timestamp_ms(arg2), arg3);
    }

    public fun collect_cetus_sui_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) {
        assert_pool<T0, 0x2::sui::SUI, T0>(arg0, arg2);
        let v0 = 0x1::option::extract<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position);
        collect_position_sui_first<T0>(arg0, arg1, &v0, arg2, arg3, arg4);
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, v0);
        buyback_cetus_sui_first_impl<T0>(arg0, arg1, arg2, arg3, arg4, 5000000000, 0);
    }

    public fun collect_cetus_token_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &0x2::clock::Clock) {
        assert_pool<T0, T0, 0x2::sui::SUI>(arg0, arg2);
        let v0 = 0x1::option::extract<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position);
        collect_position_token_first<T0>(arg0, arg1, &v0, arg2, arg3, arg4);
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, v0);
        buyback_cetus_token_first_impl<T0>(arg0, arg1, arg2, arg3, arg4, 5000000000, 0);
    }

    fun collect_position_sui_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &0x2::clock::Clock) {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(arg2) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>>(arg3), 7);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<0x2::sui::SUI, T0>(arg4, arg3, arg2, true);
        let v2 = 0x2::object::id<Curve<T0>>(arg0);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_sui<T0>(&mut arg0.rewards, v2, v0, v3);
        let v4 = 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_token<T0>(&mut arg0.rewards, v2, v1, v3);
        burn<T0>(arg0, arg1, v4, 0, 2, v3);
    }

    fun collect_position_token_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &0x2::clock::Clock) {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(arg2) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg3), 7);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, 0x2::sui::SUI>(arg4, arg3, arg2, true);
        let v2 = 0x2::object::id<Curve<T0>>(arg0);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_sui<T0>(&mut arg0.rewards, v2, v1, v3);
        let v4 = 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_token<T0>(&mut arg0.rewards, v2, v0, v3);
        burn<T0>(arg0, arg1, v4, 0, 2, v3);
    }

    public fun fee(arg0: u64) : u64 {
        ((((arg0 as u128) * (80 as u128) + (10000 as u128) - 1) / (10000 as u128)) as u64)
    }

    fun finish_migration<T0>(arg0: &mut Curve<T0>, arg1: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg2: &0x2::clock::Clock) {
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg1);
        assert!(v0 > 0, 7);
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg1);
        let v2 = Migrated{
            curve_id     : 0x2::object::id<Curve<T0>>(arg0),
            pool_id      : v1,
            position_id  : 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg1),
            liquidity    : v0,
            timestamp_ms : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<Migrated>(v2);
        arg0.pool_id = 0x1::option::some<0x2::object::ID>(v1);
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, arg1);
        arg0.status = 2;
    }

    public fun gross_for_net(arg0: u64) : u64 {
        ((((arg0 as u128) * (10000 as u128) + ((10000 - 80) as u128) - 1) / ((10000 - 80) as u128)) as u64)
    }

    public fun launch<T0>(arg0: 0x2::coin_registry::CurrencyInitializer<T0>, arg1: 0x2::coin::TreasuryCap<T0>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: u8, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::validate_mode(arg9);
        assert!(0x2::coin::total_supply<T0>(&arg1) == 0, 1);
        0x2::coin_registry::make_supply_burn_only_init<T0>(&mut arg0, arg1);
        0x2::coin_registry::finalize_and_delete_metadata_cap<T0>(arg0, arg11);
        let v0 = Curve<T0>{
            id                   : 0x2::object::new(arg11),
            creator              : 0x2::tx_context::sender(arg11),
            tokens               : 0x2::coin::into_balance<T0>(0x2::coin::mint<T0>(&mut arg1, 1000000000000000, arg11)),
            sui                  : 0x2::balance::zero<0x2::sui::SUI>(),
            virtual_token        : 1519649953003025,
            status               : 0,
            pool_id              : 0x1::option::none<0x2::object::ID>(),
            rewards              : 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::new<T0>(arg9, 0x2::tx_context::sender(arg11)),
            burned               : 0,
            last_pool_buyback_ms : 0,
            position             : 0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(),
        };
        let v1 = Launched{
            curve_id     : 0x2::object::id<Curve<T0>>(&v0),
            coin_type    : 0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>())),
            creator      : 0x2::tx_context::sender(arg11),
            name         : arg2,
            symbol       : arg3,
            description  : arg4,
            image_url    : arg5,
            website      : arg6,
            twitter      : arg7,
            telegram     : arg8,
            timestamp_ms : 0x2::clock::timestamp_ms(arg10),
            fee_mode     : arg9,
            fee_bps      : 80,
        };
        0x2::event::emit<Launched>(v1);
        0x2::transfer::share_object<Curve<T0>>(v0);
    }

    public fun migrate_existing_sui_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_ready_to_migrate<T0>(arg0);
        let v0 = &mut arg0.sui;
        let v1 = &mut arg0.tokens;
        finish_migration<T0>(arg0, add_existing<0x2::sui::SUI, T0>(v0, v1, arg1, arg2, arg3, arg4), arg3);
    }

    public fun migrate_existing_token_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_ready_to_migrate<T0>(arg0);
        let v0 = &mut arg0.tokens;
        let v1 = &mut arg0.sui;
        finish_migration<T0>(arg0, add_existing<T0, 0x2::sui::SUI>(v0, v1, arg1, arg2, arg3, arg4), arg3);
    }

    public fun migrate_sui_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_ready_to_migrate<T0>(arg0);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3<0x2::sui::SUI, T0>(arg2, arg1, 60, (sqrt(((0x2::balance::value<T0>(&arg0.tokens) as u256) << 128) / (0x2::balance::value<0x2::sui::SUI>(&arg0.sui) as u256)) as u128), 0x1::string::utf8(b""), 4294523716, 443580, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.sui), arg4), 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.tokens), arg4), true, arg3, arg4);
        0x2::balance::join<T0>(&mut arg0.tokens, 0x2::coin::into_balance<T0>(v2));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.sui, 0x2::coin::into_balance<0x2::sui::SUI>(v1));
        finish_migration<T0>(arg0, v0, arg3);
    }

    public fun migrate_token_first<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_ready_to_migrate<T0>(arg0);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3<T0, 0x2::sui::SUI>(arg2, arg1, 60, (sqrt(((0x2::balance::value<0x2::sui::SUI>(&arg0.sui) as u256) << 128) / (0x2::balance::value<T0>(&arg0.tokens) as u256)) as u128), 0x1::string::utf8(b""), 4294523716, 443580, 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.tokens), arg4), 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.sui), arg4), true, arg3, arg4);
        0x2::balance::join<T0>(&mut arg0.tokens, 0x2::coin::into_balance<T0>(v1));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.sui, 0x2::coin::into_balance<0x2::sui::SUI>(v2));
        finish_migration<T0>(arg0, v0, arg3);
    }

    public fun migration_price_compatible(arg0: u64, arg1: u64, arg2: u64) : bool {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            return false
        };
        let v1 = (arg0 as u256) * (arg2 as u256);
        let v2 = ((4224878260 as u256) + (arg0 as u256)) * (arg1 as u256);
        let v3 = if (v1 >= v2) {
            v1 - v2
        } else {
            v2 - v1
        };
        v3 * (10000 as u256) <= v2
    }

    public fun pool_price_compatible(arg0: u64, arg1: u64, arg2: u128) : bool {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            return false
        };
        let v1 = sqrt(((arg1 as u256) << 128) / (arg0 as u256));
        let v2 = (arg2 as u256);
        v2 * 1000 >= v1 * 995 && v2 * 1000 <= v1 * 1005
    }

    public fun process_curve_buyback<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &0x2::clock::Clock) {
        settle_curve_buyback<T0>(arg0, arg1, arg2);
    }

    public fun quote_buy(arg0: u64, arg1: u64, arg2: u64) : (u64, u64, u64, u64) {
        if (arg1 >= 3000000000) {
            return (0, 0, 0, 0)
        };
        let v0 = 0x1::u64::min(arg2, gross_for_net(3000000000 - arg1));
        let v1 = fee(v0);
        let v2 = v0 - v1;
        (v0, v1, v2, raw_buy(arg0, arg1, v2))
    }

    public fun quote_sell(arg0: u64, arg1: u64, arg2: u64) : (u64, u64, u64) {
        let v0 = fee(arg2);
        let v1 = arg2 - v0;
        (v0, v1, ((((4224878260 + arg1) as u128) * (v1 as u128) / ((arg0 as u128) + (v1 as u128))) as u64))
    }

    fun raw_buy(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg2 as u128) / ((4224878260 + arg1 + arg2) as u128)) as u64)
    }

    public fun sell<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg0.status == 0 || arg0.status == 1, 2);
        assert!(0x2::coin_registry::is_supply_burn_only<T0>(arg1), 8);
        let v0 = 0x2::coin::value<T0>(&arg2);
        let (v1, v2, v3) = quote_sell(arg0.virtual_token, 0x2::balance::value<0x2::sui::SUI>(&arg0.sui), v0);
        assert!(v3 > 0 && v2 > 0, 3);
        assert!(v3 >= arg3, 4);
        assert!(v3 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.sui), 5);
        let v4 = 0x2::object::id<Curve<T0>>(arg0);
        let v5 = 0x2::clock::timestamp_ms(arg4);
        0x2::balance::join<T0>(&mut arg0.tokens, 0x2::coin::into_balance<T0>(arg2));
        arg0.virtual_token = arg0.virtual_token + v2;
        let v6 = 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::receive_token<T0>(&mut arg0.rewards, v4, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, v1, arg5)), v5);
        burn<T0>(arg0, arg1, v6, 0, 0, v5);
        let v7 = 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.sui, v3), arg5);
        arg0.status = 0;
        settle_curve_buyback<T0>(arg0, arg1, arg4);
        let v8 = Trade{
            curve_id      : v4,
            trader        : 0x2::tx_context::sender(arg5),
            is_buy        : false,
            sui_amount    : v3,
            token_amount  : v0,
            real_sui      : 0x2::balance::value<0x2::sui::SUI>(&arg0.sui),
            virtual_token : arg0.virtual_token,
            timestamp_ms  : v5,
            fee_amount    : v1,
            fee_asset     : 1,
        };
        0x2::event::emit<Trade>(v8);
        v7
    }

    fun settle_curve_buyback<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: &0x2::clock::Clock) {
        if (arg0.status == 2) {
            return
        };
        let v0 = 0x1::u64::min(0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::buyback_balance<T0>(&arg0.rewards), 3000000000 - 0x2::balance::value<0x2::sui::SUI>(&arg0.sui));
        if (v0 == 0) {
            return
        };
        let v1 = raw_buy(arg0.virtual_token, 0x2::balance::value<0x2::sui::SUI>(&arg0.sui), v0);
        if (v1 == 0) {
            return
        };
        assert!(v1 <= 0x2::balance::value<T0>(&arg0.tokens), 5);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.sui, 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::take_buyback<T0>(&mut arg0.rewards, v0));
        arg0.virtual_token = arg0.virtual_token - v1;
        let v2 = 0x2::balance::split<T0>(&mut arg0.tokens, v1);
        burn<T0>(arg0, arg1, v2, v0, 1, 0x2::clock::timestamp_ms(arg2));
        if (0x2::balance::value<0x2::sui::SUI>(&arg0.sui) >= 3000000000) {
            arg0.status = 1;
        };
    }

    fun sqrt(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = (arg0 + 1) / 2;
        while (v0 < arg0) {
            let v1 = v0 + arg0 / v0;
            v0 = v1 / 2;
        };
        arg0
    }

    public fun stake<T0>(arg0: &mut Curve<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::stake<T0>(&mut arg0.rewards, 0x2::object::id<Curve<T0>>(arg0), arg1, 0x2::clock::timestamp_ms(arg2), arg3);
    }

    public fun unstake<T0>(arg0: &mut Curve<T0>, arg1: &mut 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::StakePosition<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards::unstake<T0>(&mut arg0.rewards, arg1, 0x2::object::id<Curve<T0>>(arg0), arg2, 0x2::clock::timestamp_ms(arg3), arg4);
    }

    // decompiled from Move bytecode v7
}

