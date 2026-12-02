module 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::mining {
    struct MiningPool has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        dynamic_pool: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        ops_reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        claim_v1_reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        claim_mcap_reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        reverse_insurance: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        daily_release_bps: u64,
        v1_area_usd: u64,
        v2_area_usd: u64,
        v3_area_usd: u64,
        v4_area_usd: u64,
        v5_area_usd: u64,
        v1_share_bps: u64,
        v2_share_bps: u64,
        v3_share_bps: u64,
        v4_share_bps: u64,
        v5_share_bps: u64,
        total_static: u64,
        total_dynamic: u64,
        total_ops: u64,
        total_claim_fee: u64,
        participants: u64,
        last_joiner: address,
        last_release_day: u64,
    }

    struct MinerPosition has store, key {
        id: 0x2::object::UID,
        owner: address,
        vault_share_id: 0x2::object::ID,
        principal: u64,
        pool_principal: u64,
        claimed_gross: u64,
        claimed: u64,
        level: u8,
        exit_x100: u64,
        exited: bool,
        insurance_exited: bool,
        pending_static: u64,
        pending_dynamic: u64,
        valid_invites: u64,
        holding_usd: u64,
        network_usd: u64,
        small_area_usd: u64,
        referrer: address,
        warehouse_round: u64,
        next_opened: bool,
        newbie_days_left: u64,
        last_settled_day: u64,
    }

    struct JoinedEvent has copy, drop {
        user: address,
        amount: u64,
        pool_principal: u64,
        level: u8,
    }

    struct SharedPositionCreated has copy, drop {
        owner: address,
        position_id: 0x2::object::ID,
        share_id: 0x2::object::ID,
        round: u64,
    }

    struct PositionMigrated has copy, drop {
        owner: address,
        old_position_id: 0x2::object::ID,
        new_position_id: 0x2::object::ID,
        share_id: 0x2::object::ID,
    }

    struct RewardCredited has copy, drop {
        owner: address,
        position_id: 0x2::object::ID,
        static_base: u64,
        newbie_bonus: u64,
        referral_bonus: u64,
        dynamic_reward: u64,
        reverse_compensation: u64,
    }

    struct ClaimedEvent has copy, drop {
        user: address,
        gross: u64,
        fee: u64,
        net: u64,
        to_v1: u64,
        to_mcap: u64,
        to_reverse: u64,
    }

    struct DailyReleaseEvent has copy, drop {
        total: u64,
        to_ops: u64,
        to_static: u64,
        to_dynamic: u64,
        daily_release_bps: u64,
    }

    public fun join(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare) {
        join_internal(arg0, arg1, arg2, arg3, arg4, true, arg5)
    }

    public fun exit_x100() : u64 {
        230
    }

    public fun accrue_static_day(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MinerPosition, arg2: &mut MiningPool, arg3: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg4: &0x2::clock::Clock) {
        assert!(!is_exited(arg1), 6);
        assert!(arg1.referrer == @0x0, 11);
        assert!(0x2::clock::timestamp_ms(arg4) / 86400000 + 2 >= arg1.last_settled_day, 7);
        arg1.last_settled_day = arg1.last_settled_day + 1;
        let v0 = static_daily_for_pool_principal(arg3, arg1.pool_principal);
        let v1 = v0;
        if (arg1.newbie_days_left > 0) {
            v1 = v0 + newbie_hashpower_bonus(arg3, arg1.pool_principal);
            arg1.newbie_days_left = arg1.newbie_days_left - 1;
        };
        let v2 = exit_cap(arg1);
        let v3 = if (arg1.claimed_gross + arg1.pending_static + arg1.pending_dynamic >= v2) {
            0
        } else {
            v2 - arg1.claimed_gross - arg1.pending_static - arg1.pending_dynamic
        };
        let v4 = if (v1 > v3) {
            v3
        } else {
            v1
        };
        if (v4 == 0) {
            arg1.exited = true;
            return
        };
        arg1.pending_static = arg1.pending_static + v4;
        arg2.total_static = arg2.total_static + v4;
        let v5 = referral_eligible_static(v0, v4);
        emit_reward(arg1, v5, v4 - v5, 0, 0, 0);
        if (arg1.claimed_gross + arg1.pending_static + arg1.pending_dynamic >= v2) {
            arg1.exited = true;
        };
    }

    public fun accrue_static_with_referral(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut MinerPosition, arg4: &mut MiningPool, arg5: &0x2::clock::Clock) {
        assert!(!is_exited(arg2), 6);
        assert!(arg2.referrer != @0x0 && arg3.owner == arg2.referrer, 11);
        assert!(0x2::clock::timestamp_ms(arg5) / 86400000 + 2 >= arg2.last_settled_day, 7);
        arg2.last_settled_day = arg2.last_settled_day + 1;
        let v0 = static_daily_for_pool_principal(arg1, arg2.pool_principal);
        let v1 = v0;
        if (arg2.newbie_days_left > 0) {
            v1 = v0 + newbie_hashpower_bonus(arg1, arg2.pool_principal);
            arg2.newbie_days_left = arg2.newbie_days_left - 1;
        };
        let v2 = exit_cap(arg2);
        let v3 = arg2.pending_static + arg2.pending_dynamic;
        let v4 = if (arg2.claimed_gross + v3 >= v2) {
            0
        } else {
            v2 - arg2.claimed_gross - v3
        };
        let v5 = if (v1 > v4) {
            v4
        } else {
            v1
        };
        if (v5 == 0) {
            arg2.exited = true;
            return
        };
        arg2.pending_static = arg2.pending_static + v5;
        arg4.total_static = arg4.total_static + v5;
        let v6 = referral_eligible_static(v0, v5);
        emit_reward(arg2, v6, v5 - v6, 0, 0, 0);
        let v7 = if (arg2.referrer != @0x0) {
            if (arg3.owner == arg2.referrer) {
                !is_exited(arg3)
            } else {
                false
            }
        } else {
            false
        };
        if (v7) {
            let v8 = direct_static_reward(arg1, referral_eligible_static(v0, v5));
            let v9 = exit_cap(arg3);
            let v10 = arg3.pending_static + arg3.pending_dynamic;
            let v11 = if (arg3.claimed_gross + v10 >= v9) {
                0
            } else {
                v9 - arg3.claimed_gross - v10
            };
            let v12 = if (v8 > v11) {
                v11
            } else {
                v8
            };
            if (v12 > 0) {
                arg3.pending_static = arg3.pending_static + v12;
                arg4.total_static = arg4.total_static + v12;
                emit_reward(arg3, 0, 0, v12, 0, 0);
            };
        };
        if (arg2.claimed_gross + arg2.pending_static + arg2.pending_dynamic >= v2) {
            arg2.exited = true;
        };
    }

    public fun allocate_dynamic(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut MinerPosition, arg3: u64) {
        assert!(!is_exited(arg2), 6);
        assert!(arg3 > 0, 4);
        let v0 = exit_cap(arg2);
        let v1 = arg2.pending_static + arg2.pending_dynamic;
        let v2 = if (arg2.claimed_gross + v1 >= v0) {
            0
        } else {
            v0 - arg2.claimed_gross - v1
        };
        let v3 = if (arg3 > v2) {
            v2
        } else {
            arg3
        };
        assert!(v3 > 0, 6);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.dynamic_pool) >= v3, 3);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.dynamic_pool, v3));
        arg2.pending_dynamic = arg2.pending_dynamic + v3;
        emit_reward(arg2, 0, 0, 0, v3, 0);
    }

    public fun allocate_dynamic_for_member(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MiningPool, arg3: &mut MinerPosition, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = if (is_exited(arg3)) {
            true
        } else if (arg3.level == 0) {
            true
        } else {
            arg4 == 0
        };
        if (v0) {
            return
        };
        let (_, _, v3) = same_level_member_share(arg6, arg4, arg3.small_area_usd, arg5);
        if (v3 == 0) {
            return
        };
        let v4 = exit_cap(arg3);
        let v5 = arg3.pending_static + arg3.pending_dynamic;
        let v6 = if (arg3.claimed_gross + v5 >= v4) {
            0
        } else {
            v4 - arg3.claimed_gross - v5
        };
        let v7 = 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg2.dynamic_pool);
        let v8 = if (v3 > v7) {
            v7
        } else {
            v3
        };
        let v9 = if (v8 > v6) {
            v6
        } else {
            v8
        };
        if (v9 == 0) {
            return
        };
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg2.reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg2.dynamic_pool, v9));
        arg3.pending_dynamic = arg3.pending_dynamic + v9;
        emit_reward(arg3, 0, 0, 0, v9, 0);
    }

    fun calc_level_by_area(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u8 {
        let (v0, v1, v2, v3, v4, _, _, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::levels(arg0);
        if (arg1 >= v4) {
            5
        } else if (arg1 >= v3) {
            4
        } else if (arg1 >= v2) {
            3
        } else if (arg1 >= v1) {
            2
        } else if (arg1 >= v0) {
            1
        } else {
            0
        }
    }

    public fun claim(arg0: &mut MiningPool, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        claim_internal(arg0, arg1, arg2, true, arg3)
    }

    public fun claim_and_exit_vault(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>) {
        assert!(arg3.owner == 0x2::tx_context::sender(arg5), 2);
        compensate_last_joiner(arg0, arg3);
        let v0 = claim_internal(arg0, arg2, arg3, false, arg5);
        (v0, exit_vault(arg1, arg2, arg3, arg4, arg5))
    }

    public fun claim_fee_bps() : u64 {
        1000
    }

    public fun claim_fee_split_bps() : (u64, u64, u64) {
        (300, 300, 400)
    }

    fun claim_internal(arg0: &mut MiningPool, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MinerPosition, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2.owner == 0x2::tx_context::sender(arg4), 2);
        let v0 = arg2.pending_static + arg2.pending_dynamic;
        assert!(v0 > 0, 3);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reserve) >= v0, 3);
        let (v1, v2, v3, v4, v5) = split_claim_fee(arg1, v0);
        let v6 = 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, v0);
        if (v2 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.claim_v1_reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut v6, v2));
        };
        if (v3 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.claim_mcap_reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut v6, v3));
        };
        if (v4 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reverse_insurance, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut v6, v4));
        };
        arg0.total_claim_fee = arg0.total_claim_fee + v1;
        arg2.claimed_gross = arg2.claimed_gross + v0;
        arg2.claimed = arg2.claimed + v5;
        arg2.pending_static = 0;
        arg2.pending_dynamic = 0;
        if (arg2.claimed_gross >= exit_cap(arg2)) {
            arg2.exited = true;
        };
        if (arg3) {
            compensate_last_joiner(arg0, arg2);
        };
        let v7 = ClaimedEvent{
            user       : 0x2::tx_context::sender(arg4),
            gross      : v0,
            fee        : v1,
            net        : v5,
            to_v1      : v2,
            to_mcap    : v3,
            to_reverse : v4,
        };
        0x2::event::emit<ClaimedEvent>(v7);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(v6, arg4)
    }

    fun compensate_last_joiner(arg0: &mut MiningPool, arg1: &mut MinerPosition) {
        if (is_exited(arg1)) {
            return
        };
        if (arg1.owner != arg0.last_joiner) {
            return
        };
        let v0 = 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reverse_insurance);
        let v1 = exit_cap(arg1) - arg1.claimed_gross - arg1.pending_static - arg1.pending_dynamic;
        let v2 = if (v0 < v1) {
            v0
        } else {
            v1
        };
        if (v2 == 0) {
            return
        };
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reverse_insurance, v2));
        arg1.pending_static = arg1.pending_static + v2;
        emit_reward(arg1, 0, 0, 0, 0, v2);
    }

    fun configured_static_on_pool_bps(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        let (v0, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::rewards(arg0);
        v0
    }

    public fun daily_release_bps(arg0: &MiningPool) : u64 {
        arg0.daily_release_bps
    }

    public fun default_daily_release_bps() : u64 {
        400
    }

    public fun direct_static_bps() : u64 {
        2000
    }

    public fun direct_static_reward(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u64 {
        let (_, v1, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::rewards(arg0);
        mul_div(arg1, v1, 10000)
    }

    public fun dynamic_equal_bps() : u64 {
        3000
    }

    public fun dynamic_pool_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.dynamic_pool)
    }

    public fun dynamic_weighted_bps() : u64 {
        7000
    }

    fun emit_reward(arg0: &MinerPosition, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = RewardCredited{
            owner                : arg0.owner,
            position_id          : 0x2::object::id<MinerPosition>(arg0),
            static_base          : arg1,
            newbie_bonus         : arg2,
            referral_bonus       : arg3,
            dynamic_reward       : arg4,
            reverse_compensation : arg5,
        };
        0x2::event::emit<RewardCredited>(v0);
    }

    public fun exit_cap(arg0: &MinerPosition) : u64 {
        mul_div(arg0.principal, arg0.exit_x100, 100)
    }

    public fun exit_vault(arg0: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2.owner == 0x2::tx_context::sender(arg4), 2);
        assert!(0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(arg3) == arg2.vault_share_id, 9);
        assert!(arg2.pending_static == 0 && arg2.pending_dynamic == 0, 8);
        let (v0, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::claim_rules(arg1);
        arg2.insurance_exited = true;
        arg2.exited = true;
        0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::exit(arg0, arg3, arg2.principal, arg2.claimed_gross + arg2.pending_static + arg2.pending_dynamic, v0, arg4)
    }

    public fun fund_alloc_bps() : (u64, u64, u64) {
        (4500, 5000, 500)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = MiningPool{
            id                 : 0x2::object::new(arg0),
            reserve            : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            dynamic_pool       : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            ops_reserve        : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            claim_v1_reserve   : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            claim_mcap_reserve : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            reverse_insurance  : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            daily_release_bps  : 400,
            v1_area_usd        : 3000,
            v2_area_usd        : 10000,
            v3_area_usd        : 50000,
            v4_area_usd        : 300000,
            v5_area_usd        : 2000000,
            v1_share_bps       : 4500,
            v2_share_bps       : 2500,
            v3_share_bps       : 1500,
            v4_share_bps       : 1000,
            v5_share_bps       : 500,
            total_static       : 0,
            total_dynamic      : 0,
            total_ops          : 0,
            total_claim_fee    : 0,
            participants       : 0,
            last_joiner        : @0x0,
            last_release_day   : 0,
        };
        0x2::transfer::share_object<MiningPool>(v0);
    }

    public fun is_exited(arg0: &MinerPosition) : bool {
        arg0.exited || arg0.claimed_gross + arg0.pending_static + arg0.pending_dynamic >= exit_cap(arg0)
    }

    public fun is_valid_account(arg0: u64, arg1: u64) : bool {
        arg0 >= 10 && arg1 >= 1000
    }

    fun join_internal(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg4: &0x2::clock::Clock, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare) {
        let v0 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg3);
        assert!(v0 > 0, 4);
        let (v1, v2, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::fund_alloc(arg2);
        let v4 = mul_div(v0, v2, 10000);
        let v5 = mul_div(v0, v1, 10000);
        let v6 = v0 - v4 - v5;
        let v7 = 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg3);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut v7, v4));
        if (v6 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.ops_reserve, v7);
            arg0.total_ops = arg0.total_ops + v6;
        } else {
            0x2::balance::destroy_zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(v7);
        };
        let v8 = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::deposit(arg1, 0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut v7, v5), arg6), arg6);
        arg0.participants = arg0.participants + 1;
        let v9 = 0x2::tx_context::sender(arg6);
        arg0.last_joiner = v9;
        let v10 = JoinedEvent{
            user           : v9,
            amount         : v0,
            pool_principal : v4,
            level          : 0,
        };
        0x2::event::emit<JoinedEvent>(v10);
        let v11 = MinerPosition{
            id               : 0x2::object::new(arg6),
            owner            : v9,
            vault_share_id   : 0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(&v8),
            principal        : v0,
            pool_principal   : v4,
            claimed_gross    : 0,
            claimed          : 0,
            level            : 0,
            exit_x100        : 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::exit_x100(arg2),
            exited           : false,
            insurance_exited : false,
            pending_static   : 0,
            pending_dynamic  : 0,
            valid_invites    : 0,
            holding_usd      : 0,
            network_usd      : 0,
            small_area_usd   : 0,
            referrer         : @0x0,
            warehouse_round  : 1,
            next_opened      : false,
            newbie_days_left : newbie_days_from_config(arg2),
            last_settled_day : 0x2::clock::timestamp_ms(arg4) / 86400000,
        };
        if (arg5) {
            let v12 = &mut v11;
            compensate_last_joiner(arg0, v12);
        };
        (v11, v8)
    }

    public fun join_shared(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare {
        let (v0, v1) = join(arg0, arg1, arg2, arg3, arg5, arg6);
        let v2 = v1;
        let v3 = v0;
        if (arg4 != @0x0) {
            let v4 = &mut v3;
            set_referrer(v4, arg4, arg6);
        };
        let v5 = SharedPositionCreated{
            owner       : v3.owner,
            position_id : 0x2::object::id<MinerPosition>(&v3),
            share_id    : 0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(&v2),
            round       : v3.warehouse_round,
        };
        0x2::event::emit<SharedPositionCreated>(v5);
        0x2::transfer::share_object<MinerPosition>(v3);
        v2
    }

    public fun level_pool_amount(arg0: &MiningPool, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: u8) : u64 {
        mul_div(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.dynamic_pool), level_share_bps(arg1, arg2), 10000)
    }

    fun level_share_bps(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u8) : u64 {
        let (_, _, _, _, _, v5, v6, v7, v8, v9) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::levels(arg0);
        if (arg1 == 1) {
            v5
        } else if (arg1 == 2) {
            v6
        } else if (arg1 == 3) {
            v7
        } else if (arg1 == 4) {
            v8
        } else if (arg1 == 5) {
            v9
        } else {
            0
        }
    }

    public fun migrate_owned_position(arg0: MinerPosition, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 2);
        assert!(0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(arg1) == arg0.vault_share_id, 9);
        let MinerPosition {
            id               : v0,
            owner            : v1,
            vault_share_id   : v2,
            principal        : v3,
            pool_principal   : v4,
            claimed_gross    : v5,
            claimed          : v6,
            level            : v7,
            exit_x100        : v8,
            exited           : v9,
            insurance_exited : v10,
            pending_static   : v11,
            pending_dynamic  : v12,
            valid_invites    : v13,
            holding_usd      : v14,
            network_usd      : v15,
            small_area_usd   : v16,
            referrer         : v17,
            warehouse_round  : v18,
            next_opened      : v19,
            newbie_days_left : v20,
            last_settled_day : v21,
        } = arg0;
        0x2::object::delete(v0);
        let v22 = MinerPosition{
            id               : 0x2::object::new(arg2),
            owner            : v1,
            vault_share_id   : v2,
            principal        : v3,
            pool_principal   : v4,
            claimed_gross    : v5,
            claimed          : v6,
            level            : v7,
            exit_x100        : v8,
            exited           : v9,
            insurance_exited : v10,
            pending_static   : v11,
            pending_dynamic  : v12,
            valid_invites    : v13,
            holding_usd      : v14,
            network_usd      : v15,
            small_area_usd   : v16,
            referrer         : v17,
            warehouse_round  : v18,
            next_opened      : v19,
            newbie_days_left : v20,
            last_settled_day : v21,
        };
        let v23 = PositionMigrated{
            owner           : v1,
            old_position_id : 0x2::object::id<MinerPosition>(&arg0),
            new_position_id : 0x2::object::id<MinerPosition>(&v22),
            share_id        : v2,
        };
        0x2::event::emit<PositionMigrated>(v23);
        0x2::transfer::share_object<MinerPosition>(v22);
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun newbie_days() : u64 {
        10
    }

    fun newbie_days_from_config(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        let (_, _, _, v3) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::rewards(arg0);
        v3
    }

    public fun newbie_hash_bps() : u64 {
        10
    }

    public fun newbie_hashpower_bonus(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u64 {
        let (_, _, v2, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::rewards(arg0);
        mul_div(arg1, v2, 10000)
    }

    public fun open_next_shared(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare, arg5: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare {
        let (v0, v1) = open_next_warehouse(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        let v2 = v1;
        let v3 = v0;
        let v4 = SharedPositionCreated{
            owner       : v3.owner,
            position_id : 0x2::object::id<MinerPosition>(&v3),
            share_id    : 0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(&v2),
            round       : v3.warehouse_round,
        };
        0x2::event::emit<SharedPositionCreated>(v4);
        0x2::transfer::share_object<MinerPosition>(v3);
        v2
    }

    public fun open_next_warehouse(arg0: &mut MiningPool, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare, arg5: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare) {
        assert!(arg3.owner == 0x2::tx_context::sender(arg7), 2);
        assert!(is_exited(arg3), 6);
        assert!(!arg3.next_opened, 10);
        assert!(0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(arg4) == arg3.vault_share_id, 9);
        assert!(arg3.pending_static == 0 && arg3.pending_dynamic == 0, 8);
        let (v0, v1) = join_internal(arg0, arg1, arg2, arg5, arg6, false, arg7);
        let v2 = v0;
        v2.warehouse_round = arg3.warehouse_round + 1;
        v2.newbie_days_left = 0;
        v2.referrer = arg3.referrer;
        v2.level = arg3.level;
        v2.valid_invites = arg3.valid_invites;
        v2.holding_usd = arg3.holding_usd;
        v2.network_usd = arg3.network_usd;
        v2.small_area_usd = arg3.small_area_usd;
        arg3.next_opened = true;
        (v2, v1)
    }

    public fun ops_reserve_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.ops_reserve)
    }

    public fun ops_share_bps() : u64 {
        500
    }

    public fun pay_from_reverse_insurance(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.reverse_insurance) >= arg2, 3);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.reverse_insurance, arg2), arg3)
    }

    public fun pool_reserve(arg0: &MiningPool) : u64 {
        0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reserve)
    }

    public fun pool_share_bps() : u64 {
        5000
    }

    public fun position_level(arg0: &MinerPosition) : u8 {
        arg0.level
    }

    public fun position_pending(arg0: &MinerPosition) : (u64, u64) {
        (arg0.pending_static, arg0.pending_dynamic)
    }

    public fun position_pool_principal(arg0: &MinerPosition) : u64 {
        arg0.pool_principal
    }

    public fun position_principal(arg0: &MinerPosition) : u64 {
        arg0.principal
    }

    public fun position_small_area(arg0: &MinerPosition) : u64 {
        arg0.small_area_usd
    }

    public fun preview_daily_release(arg0: &MiningPool, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : (u64, u64, u64, u64) {
        let (v0, v1, v2, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::daily_release(arg1);
        let v4 = mul_div(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reserve), v0, 10000);
        let v5 = mul_div(v4, v1, 10000);
        let v6 = mul_div(v4, v2, 10000);
        (v4, v5, v6, v4 - v5 - v6)
    }

    public fun preview_vault_exit(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: &MinerPosition, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare) : (u64, u64, u64) {
        assert!(0x2::object::id<0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::VaultShare>(arg2) == arg1.vault_share_id, 9);
        let (v0, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::claim_rules(arg0);
        0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::preview_exit(arg2, arg1.principal, arg1.claimed_gross + arg1.pending_static + arg1.pending_dynamic, v0)
    }

    public fun qualifies_v1(arg0: u64) : bool {
        arg0 >= 10
    }

    public fun referral_eligible_static(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun reverse_insurance_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reverse_insurance)
    }

    public fun run_daily_release(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3) / 86400000;
        assert!(v0 > arg1.last_release_day, 7);
        arg1.last_release_day = v0;
        let (v1, v2, v3, v4) = preview_daily_release(arg1, arg2);
        if (v1 == 0) {
            return
        };
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.reserve) >= v2 + v4, 3);
        if (v2 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.ops_reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.reserve, v2));
            arg1.total_ops = arg1.total_ops + v2;
        };
        if (v4 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.dynamic_pool, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.reserve, v4));
            arg1.total_dynamic = arg1.total_dynamic + v4;
        };
        let v5 = DailyReleaseEvent{
            total             : v1,
            to_ops            : v2,
            to_static         : v3,
            to_dynamic        : v4,
            daily_release_bps : arg1.daily_release_bps,
        };
        0x2::event::emit<DailyReleaseEvent>(v5);
    }

    public fun same_level_member_share(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        let v0 = if (arg1 == 0) {
            0
        } else {
            mul_div(arg0, 3000, 10000) / arg1
        };
        let v1 = if (arg3 == 0) {
            0
        } else {
            mul_div(mul_div(arg0, 7000, 10000), arg2, arg3)
        };
        (v0, v1, v0 + v1)
    }

    public fun set_area_thresholds(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        arg1.v1_area_usd = arg2;
        arg1.v2_area_usd = arg3;
        arg1.v3_area_usd = arg4;
        arg1.v4_area_usd = arg5;
        arg1.v5_area_usd = arg6;
    }

    public fun set_daily_release_bps(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64) {
        assert!(arg2 > 0 && arg2 <= 10000, 5);
        arg1.daily_release_bps = arg2;
    }

    public fun set_level_shares(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        assert!(arg2 + arg3 + arg4 + arg5 + arg6 == 10000, 5);
        arg1.v1_share_bps = arg2;
        arg1.v2_share_bps = arg3;
        arg1.v3_share_bps = arg4;
        arg1.v4_share_bps = arg5;
        arg1.v5_share_bps = arg6;
    }

    public fun set_referrer(arg0: &mut MinerPosition, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 2);
        assert!(arg0.referrer == @0x0, 5);
        assert!(arg1 != arg0.owner, 5);
        arg0.referrer = arg1;
    }

    fun split_claim_fee(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : (u64, u64, u64, u64, u64) {
        let (_, v1, v2, v3) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::claim_rules(arg0);
        let v4 = mul_div(arg1, v1, 10000);
        let v5 = mul_div(arg1, v2, 10000);
        let v6 = mul_div(arg1, v3, 10000);
        let v7 = v4 + v5 + v6;
        (v7, v4, v5, v6, arg1 - v7)
    }

    public fun static_daily_for_invest(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u64 {
        let (_, v1, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::fund_alloc(arg0);
        static_daily_for_pool_principal(arg0, mul_div(arg1, v1, 10000))
    }

    public fun static_daily_for_pool_principal(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u64 {
        mul_div(arg1, configured_static_on_pool_bps(arg0), 10000)
    }

    public fun static_on_pool_bps() : u64 {
        150
    }

    public fun sync_metrics(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &MiningPool, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        arg2.valid_invites = arg4;
        arg2.holding_usd = arg5;
        arg2.network_usd = arg6;
        arg2.small_area_usd = arg7;
        arg2.level = calc_level_by_area(arg1, arg7);
        arg2.exit_x100 = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::exit_x100(arg1);
    }

    public fun v1_valid_invites() : u64 {
        10
    }

    public fun valid_holding_usd() : u64 {
        10
    }

    public fun valid_network_usd() : u64 {
        1000
    }

    public fun vault_share_bps() : u64 {
        4500
    }

    public fun warehouse_round(arg0: &MinerPosition) : u64 {
        arg0.warehouse_round
    }

    public fun withdraw_claim_mcap(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.claim_mcap_reserve) >= arg2, 3);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.claim_mcap_reserve, arg2), arg3)
    }

    public fun withdraw_claim_v1(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.claim_v1_reserve) >= arg2, 3);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.claim_v1_reserve, arg2), arg3)
    }

    public fun withdraw_ops(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.ops_reserve) >= arg2, 3);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.ops_reserve, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

