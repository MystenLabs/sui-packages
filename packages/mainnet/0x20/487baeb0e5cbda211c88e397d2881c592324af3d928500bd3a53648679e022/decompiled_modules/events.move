module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events {
    struct SwapEvent has copy, drop {
        pool_id: 0x2::object::ID,
        zero_for_one: bool,
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        protocol_fee_amount: u64,
        sqrt_price_x64_before: u128,
        sqrt_price_x64_after: u128,
        tick_after: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity_after: u128,
        reserve_0_after: u64,
        reserve_1_after: u64,
        steps: u64,
        partial_fill: bool,
        stop_reason: u8,
        timestamp_ms: u64,
    }

    struct DonateEvent has copy, drop {
        pool_id: 0x2::object::ID,
        amount_0: u64,
        amount_1: u64,
        liquidity: u128,
    }

    struct OpenPositionEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        tick_lower: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        tick_upper: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
    }

    struct AddLiquidityEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        tick_lower: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        tick_upper: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity: u128,
        amount_0: u64,
        amount_1: u64,
        fee_0: u64,
        fee_1: u64,
        fee_owed_0: u64,
        fee_owed_1: u64,
        position_liquidity_after: u128,
        pool_liquidity_after: u128,
        timestamp_ms: u64,
    }

    struct RemoveLiquidityEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        tick_lower: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        tick_upper: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity: u128,
        amount_0: u64,
        amount_1: u64,
        fee_0: u64,
        fee_1: u64,
        fee_owed_0: u64,
        fee_owed_1: u64,
        position_liquidity_after: u128,
        pool_liquidity_after: u128,
        timestamp_ms: u64,
    }

    struct CollectFeesEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        amount_0: u64,
        amount_1: u64,
        timestamp_ms: u64,
    }

    struct ClaimRewardEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        timestamp_ms: u64,
    }

    struct ClosePositionEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        totals: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::PositionTotals,
    }

    struct RewarderAddedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        index: u64,
        reward_coin: 0x1::type_name::TypeName,
        emissions_per_ms_x64: u128,
        amount: u64,
        timestamp_ms: u64,
    }

    struct RewarderFundedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        shortfall_before: u64,
        shortfall_after: u64,
        timestamp_ms: u64,
    }

    struct RewarderEmissionsUpdatedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        old_emissions_per_ms_x64: u128,
        new_emissions_per_ms_x64: u128,
        timestamp_ms: u64,
    }

    struct RewardsReclaimedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        timestamp_ms: u64,
    }

    struct RewardsSettledEvent has copy, drop {
        pool_id: 0x2::object::ID,
        liquidity: u128,
        timestamp_ms: u64,
    }

    struct RewardEmergencyWithdrawnEvent has copy, drop {
        pool_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        accrued_amount: u64,
        vault_before: u64,
        vault_after: u64,
        shortfall_after: u64,
        program_ended: bool,
        sender: address,
        timestamp_ms: u64,
    }

    struct RewardShortfallReducedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        reward_coin: 0x1::type_name::TypeName,
        residual_x64: u128,
        shortfall_before: u64,
        shortfall_after: u64,
    }

    struct ProtocolFeeRateUpdatedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        old_rate: u8,
        new_rate: u8,
    }

    struct ProtocolFeeCollectedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        amount_0: u64,
        amount_1: u64,
    }

    struct VersionMigratedEvent has copy, drop {
        old_version: u64,
        new_version: u64,
    }

    struct DepositCeilingUpdatedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        old_ceiling_0: u64,
        old_ceiling_1: u64,
        new_ceiling_0: u64,
        new_ceiling_1: u64,
    }

    struct PoolPauseUpdatedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        old_flags: u64,
        new_flags: u64,
        sender: address,
    }

    struct GlobalPauseUpdatedEvent has copy, drop {
        old_flags: u64,
        new_flags: u64,
        sender: address,
    }

    struct PauserAddedEvent has copy, drop {
        pauser: address,
        sender: address,
    }

    struct PauserRemovedEvent has copy, drop {
        pauser: address,
        sender: address,
    }

    struct BitmapRepairStartedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        initialized_ticks: u64,
        sender: address,
    }

    struct BitmapRepairRestartedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        sender: address,
    }

    struct BitmapRepairFinalizedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        initialized_ticks: u64,
        sender: address,
    }

    struct CapabilityTransferredEvent has copy, drop {
        capability: u8,
        capability_id: 0x2::object::ID,
        sender: address,
        recipient: address,
    }

    public(friend) fun emit_add_liquidity(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u128, arg12: u128, arg13: u64) {
        let v0 = AddLiquidityEvent{
            pool_id                  : arg0,
            position_id              : arg1,
            tick_lower               : arg2,
            tick_upper               : arg3,
            liquidity                : arg4,
            amount_0                 : arg5,
            amount_1                 : arg6,
            fee_0                    : arg7,
            fee_1                    : arg8,
            fee_owed_0               : arg9,
            fee_owed_1               : arg10,
            position_liquidity_after : arg11,
            pool_liquidity_after     : arg12,
            timestamp_ms             : arg13,
        };
        0x2::event::emit<AddLiquidityEvent>(v0);
    }

    public(friend) fun emit_bitmap_repair_finalized(arg0: 0x2::object::ID, arg1: u64, arg2: address) {
        let v0 = BitmapRepairFinalizedEvent{
            pool_id           : arg0,
            initialized_ticks : arg1,
            sender            : arg2,
        };
        0x2::event::emit<BitmapRepairFinalizedEvent>(v0);
    }

    public(friend) fun emit_bitmap_repair_restarted(arg0: 0x2::object::ID, arg1: address) {
        let v0 = BitmapRepairRestartedEvent{
            pool_id : arg0,
            sender  : arg1,
        };
        0x2::event::emit<BitmapRepairRestartedEvent>(v0);
    }

    public(friend) fun emit_bitmap_repair_started(arg0: 0x2::object::ID, arg1: u64, arg2: address) {
        let v0 = BitmapRepairStartedEvent{
            pool_id           : arg0,
            initialized_ticks : arg1,
            sender            : arg2,
        };
        0x2::event::emit<BitmapRepairStartedEvent>(v0);
    }

    public(friend) fun emit_capability_transferred(arg0: u8, arg1: 0x2::object::ID, arg2: address, arg3: address) {
        let v0 = CapabilityTransferredEvent{
            capability    : arg0,
            capability_id : arg1,
            sender        : arg2,
            recipient     : arg3,
        };
        0x2::event::emit<CapabilityTransferredEvent>(v0);
    }

    public(friend) fun emit_claim_reward(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x1::type_name::TypeName, arg3: u64, arg4: u64) {
        let v0 = ClaimRewardEvent{
            pool_id      : arg0,
            position_id  : arg1,
            reward_coin  : arg2,
            amount       : arg3,
            timestamp_ms : arg4,
        };
        0x2::event::emit<ClaimRewardEvent>(v0);
    }

    public(friend) fun emit_close_position(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::PositionTotals) {
        let v0 = ClosePositionEvent{
            pool_id     : arg0,
            position_id : arg1,
            totals      : arg2,
        };
        0x2::event::emit<ClosePositionEvent>(v0);
    }

    public(friend) fun emit_collect_fees(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = CollectFeesEvent{
            pool_id      : arg0,
            position_id  : arg1,
            amount_0     : arg2,
            amount_1     : arg3,
            timestamp_ms : arg4,
        };
        0x2::event::emit<CollectFeesEvent>(v0);
    }

    public(friend) fun emit_deposit_ceiling_updated(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = DepositCeilingUpdatedEvent{
            pool_id       : arg0,
            old_ceiling_0 : arg1,
            old_ceiling_1 : arg2,
            new_ceiling_0 : arg3,
            new_ceiling_1 : arg4,
        };
        0x2::event::emit<DepositCeilingUpdatedEvent>(v0);
    }

    public(friend) fun emit_donate(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u128) {
        let v0 = DonateEvent{
            pool_id   : arg0,
            amount_0  : arg1,
            amount_1  : arg2,
            liquidity : arg3,
        };
        0x2::event::emit<DonateEvent>(v0);
    }

    public(friend) fun emit_global_pause_updated(arg0: u64, arg1: u64, arg2: address) {
        let v0 = GlobalPauseUpdatedEvent{
            old_flags : arg0,
            new_flags : arg1,
            sender    : arg2,
        };
        0x2::event::emit<GlobalPauseUpdatedEvent>(v0);
    }

    public(friend) fun emit_open_position(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) {
        let v0 = OpenPositionEvent{
            pool_id     : arg0,
            position_id : arg1,
            tick_lower  : arg2,
            tick_upper  : arg3,
        };
        0x2::event::emit<OpenPositionEvent>(v0);
    }

    public(friend) fun emit_pauser_added(arg0: address, arg1: address) {
        let v0 = PauserAddedEvent{
            pauser : arg0,
            sender : arg1,
        };
        0x2::event::emit<PauserAddedEvent>(v0);
    }

    public(friend) fun emit_pauser_removed(arg0: address, arg1: address) {
        let v0 = PauserRemovedEvent{
            pauser : arg0,
            sender : arg1,
        };
        0x2::event::emit<PauserRemovedEvent>(v0);
    }

    public(friend) fun emit_pool_pause_updated(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: address) {
        let v0 = PoolPauseUpdatedEvent{
            pool_id   : arg0,
            old_flags : arg1,
            new_flags : arg2,
            sender    : arg3,
        };
        0x2::event::emit<PoolPauseUpdatedEvent>(v0);
    }

    public(friend) fun emit_protocol_fee_collected(arg0: 0x2::object::ID, arg1: u64, arg2: u64) {
        let v0 = ProtocolFeeCollectedEvent{
            pool_id  : arg0,
            amount_0 : arg1,
            amount_1 : arg2,
        };
        0x2::event::emit<ProtocolFeeCollectedEvent>(v0);
    }

    public(friend) fun emit_protocol_fee_rate_updated(arg0: 0x2::object::ID, arg1: u8, arg2: u8) {
        let v0 = ProtocolFeeRateUpdatedEvent{
            pool_id  : arg0,
            old_rate : arg1,
            new_rate : arg2,
        };
        0x2::event::emit<ProtocolFeeRateUpdatedEvent>(v0);
    }

    public(friend) fun emit_remove_liquidity(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u128, arg12: u128, arg13: u64) {
        let v0 = RemoveLiquidityEvent{
            pool_id                  : arg0,
            position_id              : arg1,
            tick_lower               : arg2,
            tick_upper               : arg3,
            liquidity                : arg4,
            amount_0                 : arg5,
            amount_1                 : arg6,
            fee_0                    : arg7,
            fee_1                    : arg8,
            fee_owed_0               : arg9,
            fee_owed_1               : arg10,
            position_liquidity_after : arg11,
            pool_liquidity_after     : arg12,
            timestamp_ms             : arg13,
        };
        0x2::event::emit<RemoveLiquidityEvent>(v0);
    }

    public(friend) fun emit_reward_emergency_withdrawn(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: bool, arg8: address, arg9: u64) {
        let v0 = RewardEmergencyWithdrawnEvent{
            pool_id         : arg0,
            reward_coin     : arg1,
            amount          : arg2,
            accrued_amount  : arg3,
            vault_before    : arg4,
            vault_after     : arg5,
            shortfall_after : arg6,
            program_ended   : arg7,
            sender          : arg8,
            timestamp_ms    : arg9,
        };
        0x2::event::emit<RewardEmergencyWithdrawnEvent>(v0);
    }

    public(friend) fun emit_reward_shortfall_reduced(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x1::type_name::TypeName, arg3: u128, arg4: u64, arg5: u64) {
        let v0 = RewardShortfallReducedEvent{
            pool_id          : arg0,
            position_id      : arg1,
            reward_coin      : arg2,
            residual_x64     : arg3,
            shortfall_before : arg4,
            shortfall_after  : arg5,
        };
        0x2::event::emit<RewardShortfallReducedEvent>(v0);
    }

    public(friend) fun emit_rewarder_added(arg0: 0x2::object::ID, arg1: u64, arg2: 0x1::type_name::TypeName, arg3: u128, arg4: u64, arg5: u64) {
        let v0 = RewarderAddedEvent{
            pool_id              : arg0,
            index                : arg1,
            reward_coin          : arg2,
            emissions_per_ms_x64 : arg3,
            amount               : arg4,
            timestamp_ms         : arg5,
        };
        0x2::event::emit<RewarderAddedEvent>(v0);
    }

    public(friend) fun emit_rewarder_emissions_updated(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u128, arg3: u128, arg4: u64) {
        let v0 = RewarderEmissionsUpdatedEvent{
            pool_id                  : arg0,
            reward_coin              : arg1,
            old_emissions_per_ms_x64 : arg2,
            new_emissions_per_ms_x64 : arg3,
            timestamp_ms             : arg4,
        };
        0x2::event::emit<RewarderEmissionsUpdatedEvent>(v0);
    }

    public(friend) fun emit_rewarder_funded(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = RewarderFundedEvent{
            pool_id          : arg0,
            reward_coin      : arg1,
            amount           : arg2,
            shortfall_before : arg3,
            shortfall_after  : arg4,
            timestamp_ms     : arg5,
        };
        0x2::event::emit<RewarderFundedEvent>(v0);
    }

    public(friend) fun emit_rewards_reclaimed(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64) {
        let v0 = RewardsReclaimedEvent{
            pool_id      : arg0,
            reward_coin  : arg1,
            amount       : arg2,
            timestamp_ms : arg3,
        };
        0x2::event::emit<RewardsReclaimedEvent>(v0);
    }

    public(friend) fun emit_rewards_settled(arg0: 0x2::object::ID, arg1: u128, arg2: u64) {
        let v0 = RewardsSettledEvent{
            pool_id      : arg0,
            liquidity    : arg1,
            timestamp_ms : arg2,
        };
        0x2::event::emit<RewardsSettledEvent>(v0);
    }

    public(friend) fun emit_swap(arg0: 0x2::object::ID, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u128, arg7: u128, arg8: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg9: u128, arg10: u64, arg11: u64, arg12: u64, arg13: bool, arg14: u8, arg15: u64) {
        let v0 = SwapEvent{
            pool_id               : arg0,
            zero_for_one          : arg1,
            amount_in             : arg2,
            amount_out            : arg3,
            fee_amount            : arg4,
            protocol_fee_amount   : arg5,
            sqrt_price_x64_before : arg6,
            sqrt_price_x64_after  : arg7,
            tick_after            : arg8,
            liquidity_after       : arg9,
            reserve_0_after       : arg10,
            reserve_1_after       : arg11,
            steps                 : arg12,
            partial_fill          : arg13,
            stop_reason           : arg14,
            timestamp_ms          : arg15,
        };
        0x2::event::emit<SwapEvent>(v0);
    }

    public(friend) fun emit_version_migrated(arg0: u64, arg1: u64) {
        let v0 = VersionMigratedEvent{
            old_version : arg0,
            new_version : arg1,
        };
        0x2::event::emit<VersionMigratedEvent>(v0);
    }

    public fun stop_completed() : u8 {
        0
    }

    public fun stop_liquidity_exhausted() : u8 {
        3
    }

    public fun stop_price_limit() : u8 {
        1
    }

    public fun stop_step_cap() : u8 {
        2
    }

    // decompiled from Move bytecode v7
}

