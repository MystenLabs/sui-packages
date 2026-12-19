module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::reward_pool {
    struct RewardPool has key {
        id: 0x2::object::UID,
        version: u64,
        balance: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>,
        from_emission: u64,
        from_fees: u64,
        from_deposits: u64,
        to_staking: u64,
    }

    struct RewardPoolCreated has copy, drop {
        pool_id: 0x2::object::ID,
    }

    struct RewardDeposited has copy, drop {
        sender: address,
        amount: u64,
    }

    struct FeesDeposited has copy, drop {
        amount: u64,
    }

    struct RolloverSwept has copy, drop {
        amount: u64,
        total_swept: u64,
    }

    public fun balance(arg0: &RewardPool) : u64 {
        0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg0.balance)
    }

    public(friend) fun assert_version(arg0: &RewardPool) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    public fun create(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &mut 0x2::tx_context::TxContext) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1);
        let v0 = RewardPool{
            id            : 0x2::object::new(arg2),
            version       : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            balance       : 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(),
            from_emission : 0,
            from_fees     : 0,
            from_deposits : 0,
            to_staking    : 0,
        };
        let v1 = 0x2::object::id<RewardPool>(&v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::register_reward_pool<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1, v1);
        let v2 = RewardPoolCreated{pool_id: v1};
        0x2::event::emit<RewardPoolCreated>(v2);
        0x2::transfer::share_object<RewardPool>(v0);
    }

    public fun deposit(arg0: &mut RewardPool, arg1: 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::coin::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg1);
        assert!(v0 > 0, 13906834578070306817);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.balance, 0x2::coin::into_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1));
        arg0.from_deposits = arg0.from_deposits + v0;
        let v1 = RewardDeposited{
            sender : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<RewardDeposited>(v1);
    }

    public(friend) fun deposit_fees(arg0: &mut RewardPool, arg1: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>) {
        assert_version(arg0);
        let v0 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg1);
        assert!(v0 > 0, 13906834621019979777);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.balance, arg1);
        arg0.from_fees = arg0.from_fees + v0;
        let v1 = FeesDeposited{amount: v0};
        0x2::event::emit<FeesDeposited>(v1);
    }

    public fun from_deposits(arg0: &RewardPool) : u64 {
        arg0.from_deposits
    }

    public fun from_emission(arg0: &RewardPool) : u64 {
        arg0.from_emission
    }

    public fun from_fees(arg0: &RewardPool) : u64 {
        arg0.from_fees
    }

    public fun migrate(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut RewardPool) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<RewardPool>(arg1), arg1.version);
    }

    public fun sweep_rollover(arg0: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg1: &mut RewardPool, arg2: &0x2::clock::Clock) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg0);
        assert_version(arg1);
        let v0 = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::take_rollover<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg0, 0x2::object::id<RewardPool>(arg1), arg2);
        let v1 = 0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&v0);
        if (v1 == 0) {
            0x2::balance::destroy_zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(v0);
            return
        };
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg1.balance, v0);
        arg1.from_emission = arg1.from_emission + v1;
        let v2 = RolloverSwept{
            amount      : v1,
            total_swept : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::swept<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg0),
        };
        0x2::event::emit<RolloverSwept>(v2);
    }

    public fun to_staking(arg0: &RewardPool) : u64 {
        arg0.to_staking
    }

    public(friend) fun withdraw_for_staking(arg0: &mut RewardPool, arg1: u64) : 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3> {
        assert_version(arg0);
        arg0.to_staking = arg0.to_staking + arg1;
        0x2::balance::split<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.balance, arg1)
    }

    // decompiled from Move bytecode v7
}

