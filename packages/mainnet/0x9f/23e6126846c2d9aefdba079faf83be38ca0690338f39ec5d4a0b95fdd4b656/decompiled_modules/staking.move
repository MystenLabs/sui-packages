module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::staking {
    struct StakingPool has key {
        id: 0x2::object::UID,
        version: u64,
        reward_pool_id: 0x2::object::ID,
        guard_id: 0x2::object::ID,
        staked: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>,
        rewards: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>,
        acc_per_share: u128,
        last_update_ms: u64,
        rate_bps: u64,
        total_paid: u64,
    }

    struct StakePosition has key {
        id: 0x2::object::UID,
        pool_id: 0x2::object::ID,
        amount: u64,
        reward_debt: u128,
        pending: u64,
    }

    struct StakingCreated has copy, drop {
        pool_id: 0x2::object::ID,
        reward_pool_id: 0x2::object::ID,
        guard_id: 0x2::object::ID,
    }

    struct Staked has copy, drop {
        position_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct StakeAdded has copy, drop {
        position_id: 0x2::object::ID,
        amount: u64,
        new_amount: u64,
    }

    struct Unstaked has copy, drop {
        position_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct RewardsClaimed has copy, drop {
        position_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct RateSet has copy, drop {
        bps: u64,
    }

    struct PositionClosed has copy, drop {
        position_id: 0x2::object::ID,
        owner: address,
    }

    public(friend) fun assert_version(arg0: &StakingPool) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    public fun guard_id(arg0: &StakingPool) : 0x2::object::ID {
        arg0.guard_id
    }

    public fun reward_pool_id(arg0: &StakingPool) : 0x2::object::ID {
        arg0.reward_pool_id
    }

    fun accrue(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let (v1, v2) = step(arg0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::balance(arg1), v0);
        if (v1 > 0) {
            0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.rewards, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::withdraw_for_staking(arg1, v1));
        };
        arg0.acc_per_share = v2;
        if (v0 > arg0.last_update_ms) {
            arg0.last_update_ms = v0;
        };
    }

    fun accumulated(arg0: u64, arg1: u128) : u128 {
        (((arg0 as u256) * (arg1 as u256) / (1000000000000000000 as u256)) as u128)
    }

    public fun add_stake(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &mut StakePosition, arg3: 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg4: &0x2::clock::Clock) {
        check(arg0, arg1);
        check_position(arg0, arg2);
        let v0 = 0x2::coin::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg3);
        assert!(v0 >= 1000000000, 13906835196546121737);
        settle(arg0, arg1, arg2, arg4);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.staked, 0x2::coin::into_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg3));
        arg2.amount = arg2.amount + v0;
        arg2.reward_debt = accumulated(arg2.amount, arg0.acc_per_share);
        let v1 = StakeAdded{
            position_id : 0x2::object::id<StakePosition>(arg2),
            amount      : v0,
            new_amount  : arg2.amount,
        };
        0x2::event::emit<StakeAdded>(v1);
    }

    public fun amount(arg0: &StakePosition) : u64 {
        arg0.amount
    }

    fun check(arg0: &StakingPool, arg1: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool) {
        assert_version(arg0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::assert_version(arg1);
        assert!(0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool>(arg1) == arg0.reward_pool_id, 13906835608863113227);
    }

    fun check_position(arg0: &StakingPool, arg1: &StakePosition) {
        assert!(arg1.pool_id == 0x2::object::id<StakingPool>(arg0), 13906835626043244559);
    }

    public fun claim(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard, arg3: &mut StakePosition, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3> {
        check(arg0, arg1);
        check_position(arg0, arg3);
        assert!(0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard>(arg2) == arg0.guard_id, 13906835385524944909);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::assert_not_paused(arg2, arg4);
        settle(arg0, arg1, arg3, arg4);
        let v0 = arg3.pending;
        assert!(v0 > 0, 13906835402705207315);
        arg3.pending = 0;
        arg0.total_paid = arg0.total_paid + v0;
        let v1 = RewardsClaimed{
            position_id : 0x2::object::id<StakePosition>(arg3),
            owner       : 0x2::tx_context::sender(arg5),
            amount      : v0,
        };
        0x2::event::emit<RewardsClaimed>(v1);
        0x2::coin::from_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(0x2::balance::split<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.rewards, v0), arg5)
    }

    public fun close(arg0: &StakingPool, arg1: StakePosition, arg2: &0x2::tx_context::TxContext) {
        check_position(arg0, &arg1);
        let StakePosition {
            id          : v0,
            pool_id     : _,
            amount      : v2,
            reward_debt : _,
            pending     : v4,
        } = arg1;
        let v5 = v0;
        assert!(v2 == 0 && v4 == 0, 13906835484309717013);
        let v6 = PositionClosed{
            position_id : 0x2::object::uid_to_inner(&v5),
            owner       : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<PositionClosed>(v6);
        0x2::object::delete(v5);
    }

    public fun create(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg3: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::assert_version(arg2);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::assert_version(arg3);
        assert!(0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::reward_pool_id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool>(arg2)), 13906834913078411275);
        assert!(0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::guard_id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard>(arg3)), 13906834917373509645);
        let v0 = new_pool(0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool>(arg2), 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard>(arg3), arg4, arg5);
        let v1 = 0x2::object::id<StakingPool>(&v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::register_staking<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1, v1);
        let v2 = StakingCreated{
            pool_id        : v1,
            reward_pool_id : 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool>(arg2),
            guard_id       : 0x2::object::id<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard::Guard>(arg3),
        };
        0x2::event::emit<StakingCreated>(v2);
        0x2::transfer::share_object<StakingPool>(v0);
    }

    public fun last_update_ms(arg0: &StakingPool) : u64 {
        arg0.last_update_ms
    }

    public fun migrate(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut StakingPool) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<StakingPool>(arg1), arg1.version);
    }

    fun new_pool(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : StakingPool {
        StakingPool{
            id             : 0x2::object::new(arg3),
            version        : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            reward_pool_id : arg0,
            guard_id       : arg1,
            staked         : 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(),
            rewards        : 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(),
            acc_per_share  : 0,
            last_update_ms : 0x2::clock::timestamp_ms(arg2),
            rate_bps       : 1000,
            total_paid     : 0,
        }
    }

    public fun pending(arg0: &StakePosition) : u64 {
        arg0.pending
    }

    public fun pending_rewards(arg0: &StakingPool, arg1: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &StakePosition, arg3: &0x2::clock::Clock) : u64 {
        check_position(arg0, arg2);
        let (_, v1) = step(arg0, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::balance(arg1), 0x2::clock::timestamp_ms(arg3));
        arg2.pending + ((accumulated(arg2.amount, v1) - arg2.reward_debt) as u64)
    }

    public fun poke(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &0x2::clock::Clock) {
        check(arg0, arg1);
        accrue(arg0, arg1, arg2);
    }

    public fun pool_id(arg0: &StakePosition) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun rate_bps(arg0: &StakingPool) : u64 {
        arg0.rate_bps
    }

    public fun reward_rate_per_day(arg0: &StakingPool, arg1: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool) : u64 {
        (((0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::balance(arg1) as u128) * (arg0.rate_bps as u128) * (86400000 as u128) / (10000 as u128) * (2592000000 as u128)) as u64)
    }

    public fun rewards_balance(arg0: &StakingPool) : u64 {
        0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg0.rewards)
    }

    public fun set_rate_bps(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut StakingPool, arg2: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg3: u64, arg4: &0x2::clock::Clock) {
        check(arg1, arg2);
        assert!(arg3 >= 100 && arg3 <= 2500, 13906835557324292119);
        accrue(arg1, arg2, arg4);
        arg1.rate_bps = arg3;
        let v0 = RateSet{bps: arg3};
        0x2::event::emit<RateSet>(v0);
    }

    fun settle(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &mut StakePosition, arg3: &0x2::clock::Clock) {
        accrue(arg0, arg1, arg3);
        arg2.pending = arg2.pending + ((accumulated(arg2.amount, arg0.acc_per_share) - arg2.reward_debt) as u64);
        arg2.reward_debt = accumulated(arg2.amount, arg0.acc_per_share);
    }

    public fun stake(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        check(arg0, arg1);
        let v0 = 0x2::coin::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg2);
        assert!(v0 >= 1000000000, 13906835084876972041);
        accrue(arg0, arg1, arg3);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.staked, 0x2::coin::into_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg2));
        let v1 = StakePosition{
            id          : 0x2::object::new(arg4),
            pool_id     : 0x2::object::id<StakingPool>(arg0),
            amount      : v0,
            reward_debt : accumulated(v0, arg0.acc_per_share),
            pending     : 0,
        };
        let v2 = Staked{
            position_id : 0x2::object::id<StakePosition>(&v1),
            owner       : 0x2::tx_context::sender(arg4),
            amount      : v0,
        };
        0x2::event::emit<Staked>(v2);
        0x2::transfer::transfer<StakePosition>(v1, 0x2::tx_context::sender(arg4));
    }

    fun step(arg0: &StakingPool, arg1: u64, arg2: u64) : (u64, u128) {
        let v0 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg0.staked);
        if (v0 == 0 || arg2 <= arg0.last_update_ms) {
            return (0, arg0.acc_per_share)
        };
        let v1 = streamed(arg1, arg0.rate_bps, arg2 - arg0.last_update_ms);
        (v1, arg0.acc_per_share + (((v1 as u256) * (1000000000000000000 as u256) / (v0 as u256)) as u128))
    }

    fun streamed(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) * (arg1 as u128) * (arg2 as u128) / (10000 as u128) * (2592000000 as u128);
        if (v0 >= (arg0 as u128)) {
            arg0
        } else {
            (v0 as u64)
        }
    }

    public fun total_paid(arg0: &StakingPool) : u64 {
        arg0.total_paid
    }

    public fun total_staked(arg0: &StakingPool) : u64 {
        0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg0.staked)
    }

    public fun unstake(arg0: &mut StakingPool, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool::RewardPool, arg2: &mut StakePosition, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3> {
        check(arg0, arg1);
        check_position(arg0, arg2);
        assert!(arg3 > 0 && arg3 <= arg2.amount, 13906835303920828433);
        settle(arg0, arg1, arg2, arg4);
        arg2.amount = arg2.amount - arg3;
        arg2.reward_debt = accumulated(arg2.amount, arg0.acc_per_share);
        let v0 = Unstaked{
            position_id : 0x2::object::id<StakePosition>(arg2),
            owner       : 0x2::tx_context::sender(arg5),
            amount      : arg3,
        };
        0x2::event::emit<Unstaked>(v0);
        0x2::coin::from_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(0x2::balance::split<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.staked, arg3), arg5)
    }

    // decompiled from Move bytecode v7
}

