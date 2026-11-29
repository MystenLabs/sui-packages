module 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::reward_pool {
    struct RewardPool has key {
        id: 0x2::object::UID,
        balance: 0x2::balance::Balance<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>,
        from_emission: u64,
        from_fees: u64,
        from_deposits: u64,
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
        0x2::balance::value<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&arg0.balance)
    }

    public fun create(arg0: &0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin::AdminCap, arg1: &mut 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::Emission<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = RewardPool{
            id            : 0x2::object::new(arg2),
            balance       : 0x2::balance::zero<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(),
            from_emission : 0,
            from_fees     : 0,
            from_deposits : 0,
        };
        let v1 = 0x2::object::id<RewardPool>(&v0);
        0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::register_reward_pool<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(arg1, v1);
        let v2 = RewardPoolCreated{pool_id: v1};
        0x2::event::emit<RewardPoolCreated>(v2);
        0x2::transfer::share_object<RewardPool>(v0);
    }

    public fun deposit(arg0: &mut RewardPool, arg1: 0x2::coin::Coin<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&arg1);
        assert!(v0 > 0, 13906834539415601153);
        0x2::balance::join<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&mut arg0.balance, 0x2::coin::into_balance<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(arg1));
        arg0.from_deposits = arg0.from_deposits + v0;
        let v1 = RewardDeposited{
            sender : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<RewardDeposited>(v1);
    }

    public(friend) fun deposit_fees(arg0: &mut RewardPool, arg1: 0x2::balance::Balance<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>) {
        let v0 = 0x2::balance::value<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&arg1);
        assert!(v0 > 0, 13906834578070306817);
        0x2::balance::join<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&mut arg0.balance, arg1);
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

    public fun sweep_rollover(arg0: &mut 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::Emission<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>, arg1: &mut RewardPool, arg2: &0x2::clock::Clock) {
        let v0 = 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::take_rollover<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(arg0, 0x2::object::id<RewardPool>(arg1), arg2);
        let v1 = 0x2::balance::value<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&v0);
        if (v1 == 0) {
            0x2::balance::destroy_zero<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(v0);
            return
        };
        0x2::balance::join<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(&mut arg1.balance, v0);
        arg1.from_emission = arg1.from_emission + v1;
        let v2 = RolloverSwept{
            amount      : v1,
            total_swept : 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::swept<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest::DDEOKTEST>(arg0),
        };
        0x2::event::emit<RolloverSwept>(v2);
    }

    // decompiled from Move bytecode v7
}

