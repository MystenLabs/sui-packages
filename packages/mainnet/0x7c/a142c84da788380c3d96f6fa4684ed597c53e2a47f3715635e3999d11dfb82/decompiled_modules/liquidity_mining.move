module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining {
    struct PoolRewardManager has store, key {
        id: 0x2::object::UID,
        total_shares: u64,
        pool_rewards: vector<0x1::option::Option<PoolReward>>,
        last_update_time_ms: u64,
    }

    struct PoolReward has store, key {
        id: 0x2::object::UID,
        pool_reward_manager_id: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        start_time_ms: u64,
        end_time_ms: u64,
        total_rewards: u64,
        allocated_rewards: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        cumulative_rewards_per_share: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        num_user_reward_managers: u64,
        additional_fields: 0x2::bag::Bag,
    }

    struct RewardBalance<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct RetiredPoolRewardKey has copy, drop, store {
        index: u64,
    }

    struct UserRewardManager has store {
        pool_reward_manager_id: 0x2::object::ID,
        share: u64,
        rewards: vector<0x1::option::Option<UserReward>>,
        last_update_time_ms: u64,
    }

    struct UserReward has store {
        pool_reward_id: 0x2::object::ID,
        earned_rewards: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        cumulative_rewards_per_share: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
    }

    public(friend) fun add_pool_reward<T0>(arg0: &mut PoolRewardManager, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0x1::u64::max(arg2, 0x2::clock::timestamp_ms(arg4));
        assert!(arg3 - v0 >= 3600000, 1);
        let v1 = 0x2::bag::new(arg5);
        let v2 = RewardBalance<T0>{dummy_field: false};
        0x2::bag::add<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v1, v2, arg1);
        let v3 = PoolReward{
            id                           : 0x2::object::new(arg5),
            pool_reward_manager_id       : 0x2::object::id<PoolRewardManager>(arg0),
            coin_type                    : 0x1::type_name::with_defining_ids<T0>(),
            start_time_ms                : v0,
            end_time_ms                  : arg3,
            total_rewards                : 0x2::balance::value<T0>(&arg1),
            allocated_rewards            : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            cumulative_rewards_per_share : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            num_user_reward_managers     : 0,
            additional_fields            : v1,
        };
        let v4 = &arg0.pool_rewards;
        let v5 = 0;
        let v6 = 0;
        while (v6 < 0x1::vector::length<0x1::option::Option<PoolReward>>(v4)) {
            if (0x1::option::is_some<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(v4, v6))) {
                v5 = v5 + 1;
            };
            v6 = v6 + 1;
        };
        assert!(v5 < 75, 3);
        let v7 = find_available_index(arg0);
        0x1::option::fill<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, v7), v3);
        (v7, v0)
    }

    public(friend) fun cancel_pool_reward<T0>(arg0: &mut PoolRewardManager, arg1: u64, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        update_pool_reward_manager(arg0, arg2);
        let v0 = 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg1));
        v0.end_time_ms = 0x1::u64::min(v0.end_time_ms, 0x2::clock::timestamp_ms(arg2));
        v0.total_rewards = 0;
        let v1 = RewardBalance<T0>{dummy_field: false};
        0x2::balance::split<T0>(0x2::bag::borrow_mut<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v0.additional_fields, v1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v0.total_rewards), v0.allocated_rewards)))
    }

    public(friend) fun change_user_reward_manager_share(arg0: &mut PoolRewardManager, arg1: &mut UserRewardManager, arg2: u64, arg3: &0x2::clock::Clock) {
        update_user_reward_manager(arg0, arg1, arg3, false);
        arg0.total_shares = arg0.total_shares - arg1.share + arg2;
        arg1.share = arg2;
    }

    fun claim_retired_rewards<T0>(arg0: &mut PoolRewardManager, arg1: &mut UserRewardManager, arg2: u64) : 0x2::balance::Balance<T0> {
        let v0 = RetiredPoolRewardKey{index: arg2};
        let v1 = 0x2::dynamic_field::borrow_mut<RetiredPoolRewardKey, PoolReward>(&mut arg0.id, v0);
        assert!(v1.coin_type == 0x1::type_name::with_defining_ids<T0>(), 2);
        let UserReward {
            pool_reward_id               : v2,
            earned_rewards               : v3,
            cumulative_rewards_per_share : _,
        } = 0x1::option::extract<UserReward>(0x1::vector::borrow_mut<0x1::option::Option<UserReward>>(&mut arg1.rewards, arg2));
        assert!(v2 == 0x2::object::id<PoolReward>(v1), 0);
        v1.num_user_reward_managers = v1.num_user_reward_managers - 1;
        let v5 = RewardBalance<T0>{dummy_field: false};
        let v6 = 0x2::bag::borrow_mut<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v1.additional_fields, v5);
        0x2::balance::split<T0>(v6, 0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(v3), 0x2::balance::value<T0>(v6)))
    }

    public(friend) fun claim_rewards<T0>(arg0: &mut PoolRewardManager, arg1: &mut UserRewardManager, arg2: &0x2::clock::Clock, arg3: u64) : 0x2::balance::Balance<T0> {
        update_user_reward_manager(arg0, arg1, arg2, false);
        if (0x1::option::is_none<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg3))) {
            return claim_retired_rewards<T0>(arg0, arg1, arg3)
        };
        let v0 = 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg3));
        assert!(v0.coin_type == 0x1::type_name::with_defining_ids<T0>(), 2);
        let v1 = 0x1::vector::borrow_mut<0x1::option::Option<UserReward>>(&mut arg1.rewards, arg3);
        let v2 = 0x1::option::borrow_mut<UserReward>(v1);
        let v3 = RewardBalance<T0>{dummy_field: false};
        let v4 = 0x2::bag::borrow_mut<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v0.additional_fields, v3);
        let v5 = 0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(v2.earned_rewards), 0x2::balance::value<T0>(v4));
        v2.earned_rewards = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v2.earned_rewards, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v5));
        if (0x2::clock::timestamp_ms(arg2) >= v0.end_time_ms) {
            let UserReward {
                pool_reward_id               : _,
                earned_rewards               : _,
                cumulative_rewards_per_share : _,
            } = 0x1::option::extract<UserReward>(v1);
            v0.num_user_reward_managers = v0.num_user_reward_managers - 1;
        };
        0x2::balance::split<T0>(v4, v5)
    }

    public(friend) fun close_pool_reward<T0>(arg0: &mut PoolRewardManager, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let PoolReward {
            id                           : v0,
            pool_reward_manager_id       : _,
            coin_type                    : _,
            start_time_ms                : _,
            end_time_ms                  : v4,
            total_rewards                : _,
            allocated_rewards            : _,
            cumulative_rewards_per_share : _,
            num_user_reward_managers     : v8,
            additional_fields            : v9,
        } = 0x1::option::extract<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg1));
        let v10 = v9;
        0x2::object::delete(v0);
        let v11 = if (0x2::bag::contains<vector<u8>>(&v10, b"grace_period_ms")) {
            0x2::bag::remove<vector<u8>, u64>(&mut v10, b"grace_period_ms")
        } else {
            arg2
        };
        assert!(0x2::clock::timestamp_ms(arg3) >= v4 + v11, 7);
        assert!(v8 == 0, 4);
        let v12 = RewardBalance<T0>{dummy_field: false};
        0x2::bag::destroy_empty(v10);
        0x2::bag::remove<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v10, v12)
    }

    public(friend) fun close_retired_pool_reward<T0>(arg0: &mut PoolRewardManager, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = RetiredPoolRewardKey{index: arg1};
        let PoolReward {
            id                           : v1,
            pool_reward_manager_id       : _,
            coin_type                    : v3,
            start_time_ms                : _,
            end_time_ms                  : _,
            total_rewards                : _,
            allocated_rewards            : _,
            cumulative_rewards_per_share : _,
            num_user_reward_managers     : v9,
            additional_fields            : v10,
        } = 0x2::dynamic_field::remove<RetiredPoolRewardKey, PoolReward>(&mut arg0.id, v0);
        let v11 = v10;
        0x2::object::delete(v1);
        assert!(v3 == 0x1::type_name::with_defining_ids<T0>(), 2);
        assert!(v9 == 0, 4);
        if (0x2::bag::contains<vector<u8>>(&v11, b"grace_period_ms")) {
            0x2::bag::remove<vector<u8>, u64>(&mut v11, b"grace_period_ms");
        };
        let v12 = RewardBalance<T0>{dummy_field: false};
        0x2::bag::destroy_empty(v11);
        0x2::bag::remove<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v11, v12)
    }

    public fun coin_type(arg0: &PoolReward) : 0x1::type_name::TypeName {
        arg0.coin_type
    }

    public(friend) fun drain_pool_reward_balance<T0>(arg0: &mut PoolRewardManager, arg1: u64, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        update_pool_reward_manager(arg0, arg2);
        let v0 = 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg1));
        assert!(v0.coin_type == 0x1::type_name::with_defining_ids<T0>(), 2);
        assert!(0x2::clock::timestamp_ms(arg2) >= v0.end_time_ms, 5);
        assert!(v0.total_rewards == 0, 8);
        let v1 = RewardBalance<T0>{dummy_field: false};
        0x2::balance::withdraw_all<T0>(0x2::bag::borrow_mut<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v0.additional_fields, v1))
    }

    public fun earned_rewards(arg0: &UserReward) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.earned_rewards
    }

    public fun end_time_ms(arg0: &PoolReward) : u64 {
        arg0.end_time_ms
    }

    fun find_available_index(arg0: &mut PoolRewardManager) : u64 {
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x1::option::Option<PoolReward>>(&arg0.pool_rewards)) {
            let v1 = if (0x1::option::is_none<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, v0))) {
                let v2 = RetiredPoolRewardKey{index: v0};
                !0x2::dynamic_field::exists_<RetiredPoolRewardKey>(&arg0.id, v2)
            } else {
                false
            };
            if (v1) {
                return v0
            };
            v0 = v0 + 1;
        };
        0x1::vector::push_back<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, 0x1::option::none<PoolReward>());
        v0
    }

    public(friend) fun force_close_expired_user_reward<T0>(arg0: &mut PoolRewardManager, arg1: &mut UserRewardManager, arg2: &0x2::clock::Clock, arg3: u64) : 0x1::option::Option<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal> {
        update_user_reward_manager(arg0, arg1, arg2, false);
        let v0 = 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg3));
        assert!(v0.coin_type == 0x1::type_name::with_defining_ids<T0>(), 2);
        assert!(0x2::clock::timestamp_ms(arg2) >= v0.end_time_ms, 5);
        let v1 = RewardBalance<T0>{dummy_field: false};
        assert!(0x2::balance::value<T0>(0x2::bag::borrow<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&v0.additional_fields, v1)) == 0, 6);
        let v2 = 0x1::vector::borrow_mut<0x1::option::Option<UserReward>>(&mut arg1.rewards, arg3);
        if (0x1::option::is_none<UserReward>(v2)) {
            return 0x1::option::none<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>()
        };
        let UserReward {
            pool_reward_id               : _,
            earned_rewards               : v4,
            cumulative_rewards_per_share : _,
        } = 0x1::option::extract<UserReward>(v2);
        v0.num_user_reward_managers = v0.num_user_reward_managers - 1;
        0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(v4)
    }

    fun grace_period_ms(arg0: &PoolReward, arg1: u64) : u64 {
        if (0x2::bag::contains<vector<u8>>(&arg0.additional_fields, b"grace_period_ms")) {
            *0x2::bag::borrow<vector<u8>, u64>(&arg0.additional_fields, b"grace_period_ms")
        } else {
            arg1
        }
    }

    public(friend) fun is_drained<T0>(arg0: &PoolRewardManager, arg1: u64, arg2: &0x2::clock::Clock) : bool {
        let v0 = 0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg1);
        if (0x1::option::is_none<PoolReward>(v0)) {
            return false
        };
        let v1 = 0x1::option::borrow<PoolReward>(v0);
        let v2 = RewardBalance<T0>{dummy_field: false};
        let v3 = 0x2::bag::borrow<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&v1.additional_fields, v2);
        0x2::clock::timestamp_ms(arg2) >= v1.end_time_ms && 0x2::balance::value<T0>(v3) == 0
    }

    public fun last_update_time_ms(arg0: &UserRewardManager) : u64 {
        arg0.last_update_time_ms
    }

    public fun live_or_retired_pool_reward(arg0: &PoolRewardManager, arg1: u64) : &PoolReward {
        if (0x1::option::is_some<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg1))) {
            0x1::option::borrow<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg1))
        } else {
            let v1 = RetiredPoolRewardKey{index: arg1};
            0x2::dynamic_field::borrow<RetiredPoolRewardKey, PoolReward>(&arg0.id, v1)
        }
    }

    public(friend) fun new_pool_reward_manager(arg0: &mut 0x2::tx_context::TxContext) : PoolRewardManager {
        PoolRewardManager{
            id                  : 0x2::object::new(arg0),
            total_shares        : 0,
            pool_rewards        : 0x1::vector::empty<0x1::option::Option<PoolReward>>(),
            last_update_time_ms : 0,
        }
    }

    public(friend) fun new_user_reward_manager(arg0: &mut PoolRewardManager, arg1: &0x2::clock::Clock) : UserRewardManager {
        let v0 = UserRewardManager{
            pool_reward_manager_id : 0x2::object::id<PoolRewardManager>(arg0),
            share                  : 0,
            rewards                : 0x1::vector::empty<0x1::option::Option<UserReward>>(),
            last_update_time_ms    : 0x2::clock::timestamp_ms(arg1),
        };
        let v1 = &mut v0;
        update_user_reward_manager(arg0, v1, arg1, true);
        v0
    }

    public fun pool_reward(arg0: &PoolRewardManager, arg1: u64) : &0x1::option::Option<PoolReward> {
        0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg1)
    }

    public fun pool_reward_id(arg0: &PoolRewardManager, arg1: u64) : 0x2::object::ID {
        0x2::object::id<PoolReward>(0x1::option::borrow<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, arg1)))
    }

    public fun pool_reward_manager_id(arg0: &UserRewardManager) : 0x2::object::ID {
        arg0.pool_reward_manager_id
    }

    public fun pool_rewards(arg0: &PoolRewardManager) : &vector<0x1::option::Option<PoolReward>> {
        &arg0.pool_rewards
    }

    public(friend) fun retire_pool_reward<T0>(arg0: &mut PoolRewardManager, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) : (0x2::object::ID, 0x2::balance::Balance<T0>) {
        update_pool_reward_manager(arg0, arg3);
        let v0 = 0x1::option::extract<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg1));
        assert!(0x2::clock::timestamp_ms(arg3) >= v0.end_time_ms + grace_period_ms(&v0, arg2), 7);
        assert!(v0.coin_type == 0x1::type_name::with_defining_ids<T0>(), 2);
        let v1 = RewardBalance<T0>{dummy_field: false};
        let v2 = RetiredPoolRewardKey{index: arg1};
        0x2::dynamic_field::add<RetiredPoolRewardKey, PoolReward>(&mut arg0.id, v2, v0);
        (0x2::object::id<PoolReward>(&v0), 0x2::balance::withdraw_all<T0>(0x2::bag::borrow_mut<RewardBalance<T0>, 0x2::balance::Balance<T0>>(&mut v0.additional_fields, v1)))
    }

    public(friend) fun reward_id_and_end_time_ms(arg0: &PoolRewardManager, arg1: u64) : (0x2::object::ID, u64) {
        let v0 = live_or_retired_pool_reward(arg0, arg1);
        (0x2::object::id<PoolReward>(v0), v0.end_time_ms)
    }

    public fun rewards(arg0: &UserRewardManager) : &vector<0x1::option::Option<UserReward>> {
        &arg0.rewards
    }

    public(friend) fun set_grace_period_ms(arg0: &mut PoolRewardManager, arg1: u64, arg2: u64) {
        0x2::bag::add<vector<u8>, u64>(&mut 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, arg1)).additional_fields, b"grace_period_ms", arg2);
    }

    fun settle_retired_user_reward(arg0: &PoolRewardManager, arg1: &mut UserRewardManager, arg2: u64) {
        if (arg2 >= 0x1::vector::length<0x1::option::Option<UserReward>>(&arg1.rewards) || 0x1::option::is_none<UserReward>(0x1::vector::borrow<0x1::option::Option<UserReward>>(&arg1.rewards, arg2))) {
            return
        };
        let v0 = RetiredPoolRewardKey{index: arg2};
        if (!0x2::dynamic_field::exists_<RetiredPoolRewardKey>(&arg0.id, v0)) {
            return
        };
        let v1 = 0x2::dynamic_field::borrow<RetiredPoolRewardKey, PoolReward>(&arg0.id, v0);
        let v2 = 0x1::option::borrow_mut<UserReward>(0x1::vector::borrow_mut<0x1::option::Option<UserReward>>(&mut arg1.rewards, arg2));
        if (v2.pool_reward_id != 0x2::object::id<PoolReward>(v1)) {
            return
        };
        v2.earned_rewards = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(v2.earned_rewards, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v1.cumulative_rewards_per_share, v2.cumulative_rewards_per_share), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1.share)));
        v2.cumulative_rewards_per_share = v1.cumulative_rewards_per_share;
    }

    public fun shares(arg0: &UserRewardManager) : u64 {
        arg0.share
    }

    fun update_pool_reward_manager(arg0: &mut PoolRewardManager, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        if (v0 == arg0.last_update_time_ms) {
            return
        };
        if (arg0.total_shares == 0) {
            arg0.last_update_time_ms = v0;
            return
        };
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::option::Option<PoolReward>>(&arg0.pool_rewards)) {
            let v2 = 0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, v1);
            if (0x1::option::is_none<PoolReward>(v2)) {
                v1 = v1 + 1;
                continue
            };
            let v3 = 0x1::option::borrow_mut<PoolReward>(v2);
            if (v0 < v3.start_time_ms || arg0.last_update_time_ms >= v3.end_time_ms) {
                v1 = v1 + 1;
                continue
            };
            let v4 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v3.total_rewards), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::min(v0, v3.end_time_ms) - 0x1::u64::max(v3.start_time_ms, arg0.last_update_time_ms))), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v3.end_time_ms - v3.start_time_ms));
            v3.allocated_rewards = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(v3.allocated_rewards, v4);
            v3.cumulative_rewards_per_share = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(v3.cumulative_rewards_per_share, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(v4, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.total_shares)));
            v1 = v1 + 1;
        };
        arg0.last_update_time_ms = v0;
    }

    fun update_user_reward_manager(arg0: &mut PoolRewardManager, arg1: &mut UserRewardManager, arg2: &0x2::clock::Clock, arg3: bool) {
        assert!(0x2::object::id<PoolRewardManager>(arg0) == arg1.pool_reward_manager_id, 0);
        update_pool_reward_manager(arg0, arg2);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        if (!arg3 && v0 == arg1.last_update_time_ms) {
            return
        };
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::option::Option<PoolReward>>(&arg0.pool_rewards)) {
            if (0x1::option::is_none<PoolReward>(0x1::vector::borrow<0x1::option::Option<PoolReward>>(&arg0.pool_rewards, v1))) {
                settle_retired_user_reward(arg0, arg1, v1);
                v1 = v1 + 1;
                continue
            };
            let v2 = 0x1::option::borrow_mut<PoolReward>(0x1::vector::borrow_mut<0x1::option::Option<PoolReward>>(&mut arg0.pool_rewards, v1));
            while (0x1::vector::length<0x1::option::Option<UserReward>>(&arg1.rewards) <= v1) {
                0x1::vector::push_back<0x1::option::Option<UserReward>>(&mut arg1.rewards, 0x1::option::none<UserReward>());
            };
            let v3 = 0x1::vector::borrow_mut<0x1::option::Option<UserReward>>(&mut arg1.rewards, v1);
            if (0x1::option::is_none<UserReward>(v3)) {
                if (arg1.last_update_time_ms <= v2.end_time_ms) {
                    let v4 = if (arg1.last_update_time_ms <= v2.start_time_ms) {
                        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(v2.cumulative_rewards_per_share, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1.share))
                    } else {
                        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
                    };
                    let v5 = UserReward{
                        pool_reward_id               : 0x2::object::id<PoolReward>(v2),
                        earned_rewards               : v4,
                        cumulative_rewards_per_share : v2.cumulative_rewards_per_share,
                    };
                    0x1::option::fill<UserReward>(v3, v5);
                    v2.num_user_reward_managers = v2.num_user_reward_managers + 1;
                };
            } else {
                let v6 = 0x1::option::borrow_mut<UserReward>(v3);
                v6.earned_rewards = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(v6.earned_rewards, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v2.cumulative_rewards_per_share, v6.cumulative_rewards_per_share), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1.share)));
                v6.cumulative_rewards_per_share = v2.cumulative_rewards_per_share;
            };
            v1 = v1 + 1;
        };
        arg1.last_update_time_ms = v0;
    }

    // decompiled from Move bytecode v7
}

