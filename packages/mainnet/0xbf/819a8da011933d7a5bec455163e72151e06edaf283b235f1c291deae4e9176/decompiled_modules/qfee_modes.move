module 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qfee_modes {
    struct StateKey has copy, drop, store {
        dummy_field: bool,
    }

    struct State<phantom T0> has store {
        buyback: 0x2::balance::Balance<T0>,
        last_buyback_ms: u64,
        total_buyback_quote: u64,
        total_burned: u64,
        rewards: 0x2::balance::Balance<T0>,
        total_staked: u64,
        acc_per_token: u256,
        total_rewards: u64,
        queued: u64,
        streaming: u64,
        last_ms: u64,
        end_ms: u64,
    }

    struct Stake<phantom T0, phantom T1> has store, key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        tokens: 0x2::balance::Balance<T0>,
        reward_debt: u256,
    }

    struct QFeesDistributed has copy, drop {
        curve_id: 0x2::object::ID,
        creator: u64,
        buyback: u64,
        holders: u64,
    }

    struct QBuybackExecuted has copy, drop {
        curve_id: 0x2::object::ID,
        venue: u8,
        quote_spent: u64,
        tokens_burned: u64,
        caller_reward: u64,
        timestamp_ms: u64,
    }

    struct QStakeChanged has copy, drop {
        curve_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        owner: address,
        amount: u64,
        staked: bool,
        total_staked: u64,
    }

    struct QRewardsClaimed has copy, drop {
        curve_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct QCreatorClaimed has copy, drop {
        curve_id: 0x2::object::ID,
        creator: address,
        amount: u64,
    }

    fun release<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: u64) {
        release_tokens<T0, T1>(arg0, arg1);
        let v0 = state_mut<T0, T1>(arg0);
        let v1 = v0.streaming;
        let v2 = if (v1 == 0 || arg1 <= v0.last_ms) {
            0
        } else if (arg1 >= v0.end_ms) {
            v1
        } else {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v1, arg1 - v0.last_ms, v0.end_ms - v0.last_ms)
        };
        v0.streaming = v1 - v2;
        if (arg1 > v0.last_ms) {
            v0.last_ms = arg1;
        };
        if (v0.queued > 0) {
            v0.streaming = v0.streaming + v0.queued;
            v0.queued = 0;
            v0.end_ms = arg1 + 259200000;
        };
        if (v2 == 0) {
            return
        };
        if (v0.total_staked == 0) {
            0x2::balance::join<T1>(&mut v0.buyback, 0x2::balance::split<T1>(&mut v0.rewards, v2));
        } else {
            v0.acc_per_token = v0.acc_per_token + (v2 as u256) * 1000000000000000000 / (v0.total_staked as u256);
            v0.total_rewards = v0.total_rewards + v2;
        };
    }

    public fun add_stake<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut Stake<T0, T1>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0, 1406);
        let v1 = claim_rewards<T0, T1>(arg0, arg1, arg2, arg4, arg5);
        let v2 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v3 = state_mut<T0, T1>(arg0);
        v3.total_staked = v3.total_staked + v0;
        0x2::balance::join<T0>(&mut arg2.tokens, 0x2::coin::into_balance<T0>(arg3));
        arg2.reward_debt = (0x2::balance::value<T0>(&arg2.tokens) as u256) * v3.acc_per_token;
        let v4 = QStakeChanged{
            curve_id     : v2,
            stake_id     : 0x2::object::id<Stake<T0, T1>>(arg2),
            owner        : 0x2::tx_context::sender(arg5),
            amount       : v0,
            staked       : true,
            total_staked : v3.total_staked,
        };
        0x2::event::emit<QStakeChanged>(v4);
        v1
    }

    public(friend) fun burn_bought<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: u64, arg6: u8, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::u64::min(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(arg5, 50, 10000), 0x2::balance::value<T1>(&arg3));
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg3, v0), arg8), 0x2::tx_context::sender(arg8));
        };
        0x2::balance::join<T0>(&mut arg2, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_tokens_to_burn<T0, T1>(arg0));
        0x2::coin_registry::burn_balance<T0>(arg1, arg2);
        assert!(0x2::balance::value<T0>(&arg2) > 0, 1404);
        finish_buyback<T0, T1>(arg0, arg3, arg4 - v0, 0x2::balance::value<T0>(&arg2), v0, arg6, arg7);
    }

    public fun burn_stashed_tokens<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut 0x2::coin_registry::Currency<T0>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_graduated<T0, T1>(arg0), 1409);
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_tokens_to_burn<T0, T1>(arg0);
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 1404);
        0x2::coin_registry::burn_balance<T0>(arg2, v0);
        finish_buyback<T0, T1>(arg0, 0x2::balance::zero<T1>(), 0, v1, 0, 3, 0);
    }

    public fun buyback_on_cetus_quote_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg6);
        let (v1, v2, v3, v4) = cetus_chunk<T0, T1>(arg0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg5), v0);
        let v5 = v1;
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg4, arg5, true, true, v3, v4, arg6);
        let v9 = v8;
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v9);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg4, arg5, 0x2::balance::split<T1>(&mut v5, v10), 0x2::balance::zero<T0>(), v9);
        0x2::balance::destroy_zero<T1>(v6);
        burn_bought<T0, T1>(arg0, arg3, v7, v5, v2, v10, 1, v0, arg7);
    }

    public fun buyback_on_cetus_token_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg6);
        let (v1, v2, v3, v4) = cetus_chunk<T0, T1>(arg0, arg1, arg2, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg5), v0);
        let v5 = v1;
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg5, false, true, v3, v4, arg6);
        let v9 = v8;
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v9);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v5, v10), v9);
        0x2::balance::destroy_zero<T1>(v7);
        burn_bought<T0, T1>(arg0, arg3, v6, v5, v2, v10, 1, v0, arg7);
    }

    public fun buyback_on_curve<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::referral::Registry, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(!0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::is_sell_only(arg1), 1407);
        distribute_internal<T0, T1>(arg0);
        let (v0, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::reserves<T0, T1>(arg0);
        let v2 = 0x2::clock::timestamp_ms(arg4);
        let v3 = take_buyback_chunk<T0, T1>(arg0, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v0, 50, 10000), v2);
        let v4 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(0x2::balance::value<T1>(&v3), 50, 10000);
        if (v4 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v3, v4), arg5), 0x2::tx_context::sender(arg5));
        };
        let (v5, v6) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::buyback_buy<T0, T1>(arg0, arg2, arg3, v3, arg4);
        finish_buyback<T0, T1>(arg0, v5, 0x2::balance::value<T1>(&v3), v6, v4, 0, v2);
    }

    public(friend) fun buyback_reward_bps() : u64 {
        50
    }

    fun cetus_chunk<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::QTokenVault<T0, T1>, arg3: 0x2::object::ID, arg4: bool, arg5: u128, arg6: u64) : (0x2::balance::Balance<T1>, u64, u64, u128) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_graduated<T0, T1>(arg0), 1409);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::curve_id<T0, T1>(arg2) == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0), 1405);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::pool_id<T0, T1>(arg2) == arg3 && 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::is_token_first<T0, T1>(arg2) == arg4, 1408);
        distribute_internal<T0, T1>(arg0);
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::pool_liquidity<T0, T1>(arg0);
        assert!(v0 > 0, 1410);
        let v1 = arg5 * 25 / (10000 as u128);
        let (v2, v3) = if (arg4) {
            let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price() - 1;
            let v5 = if (arg5 + v1 > v4) {
                v4
            } else {
                arg5 + v1
            };
            (v5, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::liquidity_b_in(v0, arg5, v5))
        } else {
            let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price() + 1;
            let v7 = if (arg5 - v1 < v6) {
                v6
            } else {
                arg5 - v1
            };
            (v7, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::liquidity_a_in(v0, arg5, v7))
        };
        let v8 = take_buyback_chunk<T0, T1>(arg0, v3, arg6);
        let v9 = 0x2::balance::value<T1>(&v8);
        (v8, v9, v9 - 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v9, 50, 10000), v2)
    }

    public fun claim_creator<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(0x2::tx_context::sender(arg2) == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg0), 1401);
        distribute_internal<T0, T1>(arg0);
        let v0 = 0x2::balance::withdraw_all<T1>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator_claim_mut<T0, T1>(arg0));
        let v1 = QCreatorClaimed{
            curve_id : 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0),
            creator  : 0x2::tx_context::sender(arg2),
            amount   : 0x2::balance::value<T1>(&v0),
        };
        0x2::event::emit<QCreatorClaimed>(v1);
        0x2::coin::from_balance<T1>(v0, arg2)
    }

    fun claim_internal<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &mut Stake<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens::pay<T0>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), 0x2::object::id_address<Stake<T0, T1>>(arg1), 0x2::balance::value<T0>(&arg1.tokens), 0x2::tx_context::sender(arg2), arg2);
        let v1 = state_mut<T0, T1>(arg0);
        let v2 = (0x2::balance::value<T0>(&arg1.tokens) as u256) * v1.acc_per_token;
        arg1.reward_debt = v2;
        let v3 = 0x1::u64::min((((v2 - arg1.reward_debt) / 1000000000000000000) as u64), 0x2::balance::value<T1>(&v1.rewards) - v1.queued + v1.streaming);
        if (v3 > 0) {
            let v4 = QRewardsClaimed{
                curve_id : v0,
                stake_id : 0x2::object::id<Stake<T0, T1>>(arg1),
                owner    : 0x2::tx_context::sender(arg2),
                amount   : v3,
            };
            0x2::event::emit<QRewardsClaimed>(v4);
        };
        0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v1.rewards, v3), arg2)
    }

    public fun claim_rewards<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &mut Stake<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(arg2.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0), 1405);
        distribute_internal<T0, T1>(arg0);
        release<T0, T1>(arg0, 0x2::clock::timestamp_ms(arg3));
        claim_internal<T0, T1>(arg0, arg2, arg4)
    }

    public fun distribute<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        distribute_internal<T0, T1>(arg0);
    }

    fun distribute_internal<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>) {
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::has_fee_mode_at(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg0)), 1400);
        ensure_state<T0, T1>(arg0);
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_creator_fees<T0, T1>(arg0);
        let v1 = 0x2::balance::value<T1>(&v0);
        if (v1 == 0) {
            0x2::balance::destroy_zero<T1>(v0);
            return
        };
        let (_, v3, v4) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::fee_mode_at(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg0));
        let v5 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v1, v3, 10000);
        let v6 = v5;
        let v7 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v1, v4, 10000);
        let v8 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v9 = 0;
        if (v7 > 0) {
            let v10 = state_mut<T0, T1>(arg0);
            if (v10.total_staked > 0) {
                let v11 = state_mut<T0, T1>(arg0);
                v11.queued = v11.queued + v7;
                0x2::balance::join<T1>(&mut v11.rewards, 0x2::balance::split<T1>(&mut v0, v7));
                v9 = v7;
            } else {
                v6 = v5 + v7;
            };
        };
        let v12 = state_mut<T0, T1>(arg0);
        0x2::balance::join<T1>(&mut v12.buyback, 0x2::balance::split<T1>(&mut v0, v6));
        0x2::balance::join<T1>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator_claim_mut<T0, T1>(arg0), v0);
        let v13 = QFeesDistributed{
            curve_id : v8,
            creator  : 0x2::balance::value<T1>(&v0),
            buyback  : v6,
            holders  : v9,
        };
        0x2::event::emit<QFeesDistributed>(v13);
    }

    fun ensure_state<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>) {
        let v0 = StateKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<StateKey, State<T1>>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg0), v0)) {
            return
        };
        let v1 = StateKey{dummy_field: false};
        let v2 = State<T1>{
            buyback             : 0x2::balance::zero<T1>(),
            last_buyback_ms     : 0,
            total_buyback_quote : 0,
            total_burned        : 0,
            rewards             : 0x2::balance::zero<T1>(),
            total_staked        : 0,
            acc_per_token       : 0,
            total_rewards       : 0,
            queued              : 0,
            streaming           : 0,
            last_ms             : 0,
            end_ms              : 0,
        };
        0x2::dynamic_field::add<StateKey, State<T1>>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), v1, v2);
    }

    fun finish_buyback<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: u64, arg4: u64, arg5: u8, arg6: u64) {
        let v0 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v1 = arg2 - 0x2::balance::value<T1>(&arg1);
        let v2 = state_mut<T0, T1>(arg0);
        0x2::balance::join<T1>(&mut v2.buyback, arg1);
        v2.total_buyback_quote = v2.total_buyback_quote + v1;
        v2.total_burned = v2.total_burned + arg3;
        let v3 = QBuybackExecuted{
            curve_id      : v0,
            venue         : arg5,
            quote_spent   : v1,
            tokens_burned : arg3,
            caller_reward : arg4,
            timestamp_ms  : arg6,
        };
        0x2::event::emit<QBuybackExecuted>(v3);
    }

    public fun mc_burn<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_multichain_vault<T2>(arg2);
        burn_bought<T0, T1>(arg1, arg3, arg4, arg5, arg6, arg7, 1, 0x2::clock::timestamp_ms(arg8), arg9);
    }

    public fun mc_chunk<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: u64, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_multichain_vault<T2>(arg2);
        prepare_pool_buyback<T0, T1>(arg1, arg2);
        take_buyback_chunk<T0, T1>(arg1, arg3, 0x2::clock::timestamp_ms(arg4))
    }

    public(friend) fun prepare_pool_buyback<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_graduated<T0, T1>(arg0), 1409);
        distribute_internal<T0, T1>(arg0);
    }

    public fun release_rewards<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        distribute_internal<T0, T1>(arg0);
        release<T0, T1>(arg0, 0x2::clock::timestamp_ms(arg2));
    }

    fun release_tokens<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: u64) {
        let (_, v1, v2) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::fee_mode_at(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg0));
        if (v2 == 0) {
            return
        };
        let v3 = state_mut<T0, T1>(arg0);
        let v4 = v3.total_staked;
        let v5 = if (0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens::first_release(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0))) {
            if (v4 > 0) {
                v1 == 0
            } else {
                false
            }
        } else {
            false
        };
        let v6 = if (v5) {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::take_tokens_to_burn<T0, T1>(arg0)
        } else {
            0x2::balance::zero<T0>()
        };
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::stash_tokens<T0, T1>(arg0, 0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens::release<T0>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), v6, v4, arg1, 259200000));
    }

    public(friend) fun sqrt_step_bps() : u128 {
        25
    }

    public fun stake<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : Stake<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        let (_, _, v2) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::fee_mode_at(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid<T0, T1>(arg0));
        assert!(v2 > 0, 1402);
        let v3 = 0x2::coin::value<T0>(&arg2);
        assert!(v3 > 0, 1406);
        distribute_internal<T0, T1>(arg0);
        release<T0, T1>(arg0, 0x2::clock::timestamp_ms(arg3));
        let v4 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v5 = state_mut<T0, T1>(arg0);
        v5.total_staked = v5.total_staked + v3;
        let v6 = Stake<T0, T1>{
            id          : 0x2::object::new(arg4),
            curve_id    : v4,
            tokens      : 0x2::coin::into_balance<T0>(arg2),
            reward_debt : (v3 as u256) * v5.acc_per_token,
        };
        let v7 = QStakeChanged{
            curve_id     : v4,
            stake_id     : 0x2::object::id<Stake<T0, T1>>(&v6),
            owner        : 0x2::tx_context::sender(arg4),
            amount       : v3,
            staked       : true,
            total_staked : v5.total_staked,
        };
        0x2::event::emit<QStakeChanged>(v7);
        let (_, _) = 0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens::start<T0>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), 0x2::object::id_address<Stake<T0, T1>>(&v6));
        v6
    }

    fun state_mut<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>) : &mut State<T1> {
        ensure_state<T0, T1>(arg0);
        let v0 = StateKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<StateKey, State<T1>>(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), v0)
    }

    public(friend) fun take_buyback_chunk<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T1> {
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::min_buyback<T0, T1>(arg0);
        let v1 = state_mut<T0, T1>(arg0);
        assert!(v1.last_buyback_ms == 0 || arg2 >= v1.last_buyback_ms + 60000, 1403);
        let v2 = 0x1::u64::min(0x2::balance::value<T1>(&v1.buyback), arg1);
        assert!(v2 > 0 && v2 >= 0x1::u64::min(v0, arg1), 1404);
        v1.last_buyback_ms = arg2;
        0x2::balance::split<T1>(&mut v1.buyback, v2)
    }

    public fun unstake<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: Stake<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = &mut arg2;
        let v1 = claim_rewards<T0, T1>(arg0, arg1, v0, arg3, arg4);
        let v2 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let Stake {
            id          : v3,
            curve_id    : _,
            tokens      : v5,
            reward_debt : _,
        } = arg2;
        let v7 = v5;
        let v8 = v3;
        let v9 = 0x2::balance::value<T0>(&v7);
        let v10 = state_mut<T0, T1>(arg0);
        v10.total_staked = v10.total_staked - v9;
        let v11 = QStakeChanged{
            curve_id     : v2,
            stake_id     : 0x2::object::uid_to_inner(&v8),
            owner        : 0x2::tx_context::sender(arg4),
            amount       : v9,
            staked       : false,
            total_staked : v10.total_staked,
        };
        0x2::event::emit<QStakeChanged>(v11);
        0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens::forget(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::uid_mut<T0, T1>(arg0), 0x2::object::uid_to_address(&v8));
        0x2::object::delete(v8);
        (0x2::coin::from_balance<T0>(v7, arg4), v1)
    }

    // decompiled from Move bytecode v7
}

