module 0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::rewards {
    struct Stream has store {
        scheduled: u64,
        released: u64,
        started_ms: u64,
        finish_ms: u64,
        reward_per_token: u256,
    }

    struct Vault<phantom T0> has store {
        mode: u8,
        creator: address,
        creator_sui: 0x2::balance::Balance<0x2::sui::SUI>,
        creator_token: 0x2::balance::Balance<T0>,
        buyback_sui: 0x2::balance::Balance<0x2::sui::SUI>,
        stake_principal: 0x2::balance::Balance<T0>,
        stake_sui: 0x2::balance::Balance<0x2::sui::SUI>,
        stake_token: 0x2::balance::Balance<T0>,
        sui_stream: Stream,
        token_stream: Stream,
        collected_sui: u128,
        collected_token: u128,
    }

    struct StakePosition<phantom T0> has key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        owner: address,
        amount: u64,
        paid_sui: u256,
        paid_token: u256,
        accrued_sui: u256,
        accrued_token: u256,
    }

    struct FeesAllocated has copy, drop {
        curve_id: 0x2::object::ID,
        asset: u8,
        amount: u64,
        creator: u64,
        buyback_or_burn: u64,
        stakers: u64,
        timestamp_ms: u64,
    }

    struct CreatorClaimed has copy, drop {
        curve_id: 0x2::object::ID,
        owner: address,
        sui_amount: u64,
        token_amount: u64,
    }

    struct Staked has copy, drop {
        curve_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct Unstaked has copy, drop {
        curve_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct StakerClaimed has copy, drop {
        curve_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        owner: address,
        sui_amount: u64,
        token_amount: u64,
    }

    public(friend) fun new<T0>(arg0: u8, arg1: address) : Vault<T0> {
        validate_mode(arg0);
        Vault<T0>{
            mode            : arg0,
            creator         : arg1,
            creator_sui     : 0x2::balance::zero<0x2::sui::SUI>(),
            creator_token   : 0x2::balance::zero<T0>(),
            buyback_sui     : 0x2::balance::zero<0x2::sui::SUI>(),
            stake_principal : 0x2::balance::zero<T0>(),
            stake_sui       : 0x2::balance::zero<0x2::sui::SUI>(),
            stake_token     : 0x2::balance::zero<T0>(),
            sui_stream      : empty_stream(),
            token_stream    : empty_stream(),
            collected_sui   : 0,
            collected_token : 0,
        }
    }

    fun advance(arg0: &mut Stream, arg1: u64, arg2: u64) {
        if (arg0.scheduled == arg0.released) {
            return
        };
        if (arg1 == 0) {
            arg0.scheduled = arg0.scheduled - arg0.released;
            arg0.released = 0;
            arg0.started_ms = arg2;
            arg0.finish_ms = arg2 + 259200000;
            return
        };
        let v0 = (((arg0.scheduled as u256) * ((0x1::u64::min(arg2, arg0.finish_ms) - arg0.started_ms) as u256) / (259200000 as u256)) as u64);
        if (v0 > arg0.released) {
            arg0.reward_per_token = arg0.reward_per_token + ((v0 - arg0.released) as u256) * 1000000000000000000000000 / (arg1 as u256);
            arg0.released = v0;
        };
    }

    public(friend) fun buyback_balance<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.buyback_sui)
    }

    public(friend) fun claim_creator<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.creator, 21);
        let v0 = 0x2::tx_context::sender(arg2);
        pay<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.creator_sui), v0, arg2);
        let v1 = 0x2::tx_context::sender(arg2);
        pay<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.creator_token), v1, arg2);
        let v2 = CreatorClaimed{
            curve_id     : arg1,
            owner        : 0x2::tx_context::sender(arg2),
            sui_amount   : 0x2::balance::value<0x2::sui::SUI>(&arg0.creator_sui),
            token_amount : 0x2::balance::value<T0>(&arg0.creator_token),
        };
        0x2::event::emit<CreatorClaimed>(v2);
    }

    public(friend) fun claim_staker<T0>(arg0: &mut Vault<T0>, arg1: &mut StakePosition<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        update<T0>(arg0, arg3);
        settle<T0>(arg0, arg1, arg2, 0x2::tx_context::sender(arg4));
        let v0 = ((arg1.accrued_sui / 1000000000000000000000000) as u64);
        let v1 = ((arg1.accrued_token / 1000000000000000000000000) as u64);
        assert!(v0 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.stake_sui) && v1 <= 0x2::balance::value<T0>(&arg0.stake_token), 24);
        arg1.accrued_sui = arg1.accrued_sui % 1000000000000000000000000;
        arg1.accrued_token = arg1.accrued_token % 1000000000000000000000000;
        let v2 = 0x2::tx_context::sender(arg4);
        pay<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.stake_sui, v0), v2, arg4);
        let v3 = 0x2::tx_context::sender(arg4);
        pay<T0>(0x2::balance::split<T0>(&mut arg0.stake_token, v1), v3, arg4);
        let v4 = StakerClaimed{
            curve_id     : arg2,
            position_id  : 0x2::object::id<StakePosition<T0>>(arg1),
            owner        : 0x2::tx_context::sender(arg4),
            sui_amount   : v0,
            token_amount : v1,
        };
        0x2::event::emit<StakerClaimed>(v4);
    }

    fun empty_stream() : Stream {
        Stream{
            scheduled        : 0,
            released         : 0,
            started_ms       : 0,
            finish_ms        : 0,
            reward_per_token : 0,
        }
    }

    public fun mode<T0>(arg0: &Vault<T0>) : u8 {
        arg0.mode
    }

    fun notify(arg0: &mut Stream, arg1: u64, arg2: u64) {
        if (arg1 == 0) {
            return
        };
        arg0.scheduled = arg0.scheduled - arg0.released + arg1;
        arg0.released = 0;
        arg0.started_ms = arg2;
        arg0.finish_ms = arg2 + 259200000;
    }

    public(friend) fun pay<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        };
    }

    public(friend) fun receive_sui<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: 0x2::balance::Balance<0x2::sui::SUI>, arg3: u64) {
        update<T0>(arg0, arg3);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg2);
        let (v1, v2, v3) = split_fee(v0, arg0.mode);
        arg0.collected_sui = arg0.collected_sui + (v0 as u128);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.creator_sui, 0x2::balance::split<0x2::sui::SUI>(&mut arg2, v1));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.buyback_sui, 0x2::balance::split<0x2::sui::SUI>(&mut arg2, v2));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.stake_sui, arg2);
        let v4 = &mut arg0.sui_stream;
        notify(v4, v3, arg3);
        let v5 = FeesAllocated{
            curve_id        : arg1,
            asset           : 0,
            amount          : v0,
            creator         : v1,
            buyback_or_burn : v2,
            stakers         : v3,
            timestamp_ms    : arg3,
        };
        0x2::event::emit<FeesAllocated>(v5);
    }

    public(friend) fun receive_token<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: 0x2::balance::Balance<T0>, arg3: u64) : 0x2::balance::Balance<T0> {
        update<T0>(arg0, arg3);
        let v0 = 0x2::balance::value<T0>(&arg2);
        let (v1, v2, v3) = split_fee(v0, arg0.mode);
        arg0.collected_token = arg0.collected_token + (v0 as u128);
        0x2::balance::join<T0>(&mut arg0.creator_token, 0x2::balance::split<T0>(&mut arg2, v1));
        0x2::balance::join<T0>(&mut arg0.stake_token, arg2);
        let v4 = &mut arg0.token_stream;
        notify(v4, v3, arg3);
        let v5 = FeesAllocated{
            curve_id        : arg1,
            asset           : 1,
            amount          : v0,
            creator         : v1,
            buyback_or_burn : v2,
            stakers         : v3,
            timestamp_ms    : arg3,
        };
        0x2::event::emit<FeesAllocated>(v5);
        0x2::balance::split<T0>(&mut arg2, v2)
    }

    public(friend) fun return_buyback<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<0x2::sui::SUI>) {
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.buyback_sui, arg1);
    }

    fun settle<T0>(arg0: &Vault<T0>, arg1: &mut StakePosition<T0>, arg2: 0x2::object::ID, arg3: address) {
        assert!(arg1.owner == arg3, 21);
        assert!(arg1.curve_id == arg2, 22);
        arg1.accrued_sui = arg1.accrued_sui + (arg1.amount as u256) * (arg0.sui_stream.reward_per_token - arg1.paid_sui);
        arg1.accrued_token = arg1.accrued_token + (arg1.amount as u256) * (arg0.token_stream.reward_per_token - arg1.paid_token);
        arg1.paid_sui = arg0.sui_stream.reward_per_token;
        arg1.paid_token = arg0.token_stream.reward_per_token;
    }

    public fun split_fee(arg0: u64, arg1: u8) : (u64, u64, u64) {
        validate_mode(arg1);
        if (arg1 == 0) {
            (arg0, 0, 0)
        } else if (arg1 == 1) {
            (0, arg0, 0)
        } else if (arg1 == 2) {
            (0, 0, arg0)
        } else {
            let v3 = arg0 / 2;
            let v4 = arg0 / 4;
            (v3, v4, arg0 - v3 - v4)
        }
    }

    public(friend) fun stake<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg2);
        assert!(v0 > 0, 23);
        update<T0>(arg0, arg3);
        0x2::balance::join<T0>(&mut arg0.stake_principal, 0x2::coin::into_balance<T0>(arg2));
        let v1 = StakePosition<T0>{
            id            : 0x2::object::new(arg4),
            curve_id      : arg1,
            owner         : 0x2::tx_context::sender(arg4),
            amount        : v0,
            paid_sui      : arg0.sui_stream.reward_per_token,
            paid_token    : arg0.token_stream.reward_per_token,
            accrued_sui   : 0,
            accrued_token : 0,
        };
        let v2 = Staked{
            curve_id    : arg1,
            position_id : 0x2::object::id<StakePosition<T0>>(&v1),
            owner       : 0x2::tx_context::sender(arg4),
            amount      : v0,
        };
        0x2::event::emit<Staked>(v2);
        0x2::transfer::transfer<StakePosition<T0>>(v1, 0x2::tx_context::sender(arg4));
    }

    public fun stream_duration_ms() : u64 {
        259200000
    }

    public(friend) fun take_buyback<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<0x2::sui::SUI> {
        0x2::balance::split<0x2::sui::SUI>(&mut arg0.buyback_sui, arg1)
    }

    public(friend) fun unstake<T0>(arg0: &mut Vault<T0>, arg1: &mut StakePosition<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0 && arg3 <= arg1.amount, 23);
        update<T0>(arg0, arg4);
        settle<T0>(arg0, arg1, arg2, 0x2::tx_context::sender(arg5));
        arg1.amount = arg1.amount - arg3;
        let v0 = 0x2::tx_context::sender(arg5);
        pay<T0>(0x2::balance::split<T0>(&mut arg0.stake_principal, arg3), v0, arg5);
        let v1 = Unstaked{
            curve_id    : arg2,
            position_id : 0x2::object::id<StakePosition<T0>>(arg1),
            owner       : 0x2::tx_context::sender(arg5),
            amount      : arg3,
        };
        0x2::event::emit<Unstaked>(v1);
    }

    public(friend) fun update<T0>(arg0: &mut Vault<T0>, arg1: u64) {
        let v0 = 0x2::balance::value<T0>(&arg0.stake_principal);
        let v1 = &mut arg0.sui_stream;
        advance(v1, v0, arg1);
        let v2 = &mut arg0.token_stream;
        advance(v2, v0, arg1);
    }

    public fun validate_mode(arg0: u8) {
        assert!(arg0 < 4, 20);
    }

    // decompiled from Move bytecode v7
}

