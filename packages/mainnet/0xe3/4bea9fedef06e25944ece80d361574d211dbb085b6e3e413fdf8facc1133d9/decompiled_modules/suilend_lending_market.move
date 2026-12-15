module 0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market {
    struct ReserveRateLimiterExemptEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        exempt: bool,
    }

    struct OperationHoldEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        operation: u8,
        until_ms: u64,
        generation: u64,
        reason: u8,
        asset: 0x1::option::Option<0x1::type_name::TypeName>,
    }

    struct WithdrawHoldExemptEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        obligation_id: address,
        exempt: bool,
        generation: u64,
    }

    struct ProtocolLiquidationFeeLoweredEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        previous_protocol_liquidation_fee_bps: u64,
        protocol_liquidation_fee_bps: u64,
    }

    struct AutoHoldDurationEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        duration_ms: u64,
    }

    struct PoolRewardGracePeriodEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        grace_period_ms: u64,
    }

    struct PointsRewardForfeitedEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        obligation_id: address,
        is_deposit_reward: bool,
        reward_index: u64,
        pool_reward_id: address,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct ReserveHoldOverrideEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        borrow_generation: u64,
        withdraw_generation: u64,
    }

    struct StablePauseTrippedEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        coin_type: 0x1::type_name::TypeName,
        spot: u256,
        anchor_bps: u64,
        threshold_bps: u64,
        gap_bps: u64,
        until_ms: u64,
    }

    struct EmaPauseTrippedEvent<phantom T0> has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        coin_type: 0x1::type_name::TypeName,
        spot: u256,
        fast_ema: u256,
        slow_ema: u256,
        fast_gap_bps: u64,
        slow_gap_bps: u64,
        until_ms: u64,
    }

    public fun emit_auto_hold_duration<T0: drop>(arg0: T0, arg1: address, arg2: u64) {
        let v0 = AutoHoldDurationEvent<T0>{
            lending_market_id : arg1,
            duration_ms       : arg2,
        };
        0x2::event::emit<AutoHoldDurationEvent<T0>>(v0);
    }

    public fun emit_ema_pause_tripped<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: 0x1::type_name::TypeName, arg4: u256, arg5: u256, arg6: u256, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = EmaPauseTrippedEvent<T0>{
            lending_market_id : arg1,
            reserve_id        : arg2,
            coin_type         : arg3,
            spot              : arg4,
            fast_ema          : arg5,
            slow_ema          : arg6,
            fast_gap_bps      : arg7,
            slow_gap_bps      : arg8,
            until_ms          : arg9,
        };
        0x2::event::emit<EmaPauseTrippedEvent<T0>>(v0);
    }

    public fun emit_operation_hold<T0: drop>(arg0: T0, arg1: address, arg2: u8, arg3: u64, arg4: u64, arg5: u8, arg6: 0x1::option::Option<0x1::type_name::TypeName>) {
        let v0 = OperationHoldEvent<T0>{
            lending_market_id : arg1,
            operation         : arg2,
            until_ms          : arg3,
            generation        : arg4,
            reason            : arg5,
            asset             : arg6,
        };
        0x2::event::emit<OperationHoldEvent<T0>>(v0);
    }

    public fun emit_points_reward_forfeited<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: address, arg4: bool, arg5: u64, arg6: address, arg7: 0x1::type_name::TypeName, arg8: u64) {
        let v0 = PointsRewardForfeitedEvent<T0>{
            lending_market_id : arg1,
            reserve_id        : arg2,
            obligation_id     : arg3,
            is_deposit_reward : arg4,
            reward_index      : arg5,
            pool_reward_id    : arg6,
            coin_type         : arg7,
            amount            : arg8,
        };
        0x2::event::emit<PointsRewardForfeitedEvent<T0>>(v0);
    }

    public fun emit_pool_reward_grace_period<T0: drop>(arg0: T0, arg1: address, arg2: u64) {
        let v0 = PoolRewardGracePeriodEvent<T0>{
            lending_market_id : arg1,
            grace_period_ms   : arg2,
        };
        0x2::event::emit<PoolRewardGracePeriodEvent<T0>>(v0);
    }

    public fun emit_protocol_liquidation_fee_lowered<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: u64, arg4: u64) {
        let v0 = ProtocolLiquidationFeeLoweredEvent<T0>{
            lending_market_id                     : arg1,
            reserve_id                            : arg2,
            previous_protocol_liquidation_fee_bps : arg3,
            protocol_liquidation_fee_bps          : arg4,
        };
        0x2::event::emit<ProtocolLiquidationFeeLoweredEvent<T0>>(v0);
    }

    public fun emit_reserve_hold_override<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: u64, arg4: u64) {
        let v0 = ReserveHoldOverrideEvent<T0>{
            lending_market_id   : arg1,
            reserve_id          : arg2,
            borrow_generation   : arg3,
            withdraw_generation : arg4,
        };
        0x2::event::emit<ReserveHoldOverrideEvent<T0>>(v0);
    }

    public fun emit_reserve_rate_limiter_exempt<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: bool) {
        let v0 = ReserveRateLimiterExemptEvent<T0>{
            lending_market_id : arg1,
            reserve_id        : arg2,
            exempt            : arg3,
        };
        0x2::event::emit<ReserveRateLimiterExemptEvent<T0>>(v0);
    }

    public fun emit_stable_pause_tripped<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: 0x1::type_name::TypeName, arg4: u256, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        let v0 = StablePauseTrippedEvent<T0>{
            lending_market_id : arg1,
            reserve_id        : arg2,
            coin_type         : arg3,
            spot              : arg4,
            anchor_bps        : arg5,
            threshold_bps     : arg6,
            gap_bps           : arg7,
            until_ms          : arg8,
        };
        0x2::event::emit<StablePauseTrippedEvent<T0>>(v0);
    }

    public fun emit_withdraw_hold_exempt<T0: drop>(arg0: T0, arg1: address, arg2: address, arg3: bool, arg4: u64) {
        let v0 = WithdrawHoldExemptEvent<T0>{
            lending_market_id : arg1,
            obligation_id     : arg2,
            exempt            : arg3,
            generation        : arg4,
        };
        0x2::event::emit<WithdrawHoldExemptEvent<T0>>(v0);
    }

    // decompiled from Move bytecode v7
}

