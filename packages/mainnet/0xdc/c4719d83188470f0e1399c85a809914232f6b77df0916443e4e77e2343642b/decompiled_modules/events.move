module 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events {
    struct Event<T0: copy + drop> has copy, drop {
        pos0: T0,
    }

    struct ExtReservedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        amount: u64,
        tracked: u64,
    }

    struct ExtStakeLockedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        account_id: 0x2::object::ID,
        stake: u64,
    }

    struct ExtSettledEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        account_id: 0x1::option::Option<0x2::object::ID>,
        outcome: u8,
        stake: u64,
        net: u64,
        tracked: u64,
        fee: u64,
    }

    struct ExtFeeRoutedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        amount: u64,
        kept: u64,
        to_stakers: u64,
        to_treasury: u64,
        to_pool: u64,
    }

    struct ExtGasPaidEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct ExtReferralStagedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        referee: address,
        edge: u64,
        direct: address,
        direct_amt: u64,
        grand: address,
        grand_amt: u64,
    }

    struct ExtReferralPublishedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        who: address,
        amount: u64,
        account_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct ExtFeeSplitEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        inherit: bool,
        staker_bps: u64,
        pool_bps: u64,
    }

    struct ExtRetainEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        action: u8,
        retain_bps: u64,
        until_ms: u64,
        eta_ms: u64,
    }

    struct ExtAllowanceChangedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        kind: u8,
        action: u8,
        per_epoch: u64,
        pending: u64,
        eta_ms: u64,
    }

    struct ExtGrantEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        kind: u8,
        owner: address,
        basis: u64,
        amount: u64,
        epoch: u64,
        claimed: bool,
    }

    struct ExtUnfundedEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        action: u8,
        decl_id: u64,
        account_id: 0x1::option::Option<0x2::object::ID>,
        amount: u64,
        open_after: u64,
    }

    struct ExtQueueWinEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        witness: 0x1::type_name::TypeName,
        decl_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        paid_now: u64,
        queued: u64,
    }

    struct ExtRecapitalizeEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        amount: u64,
        tracked: u64,
        shortfall: u64,
    }

    struct ExtFreshLimitsEventV1 has copy, drop {
        exchange_id: 0x2::object::ID,
        max_age_ms: u64,
        max_note_age_ms: u64,
        short_gap_ms: u64,
        long_gap_ms: u64,
        short_margin_bps: u64,
        long_margin_bps: u64,
    }

    public(friend) fun emit<T0: copy + drop>(arg0: T0) {
        let v0 = Event<T0>{pos0: arg0};
        0x2::event::emit<Event<T0>>(v0);
    }

    public(friend) fun allowance(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u8, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = ExtAllowanceChangedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            kind        : arg2,
            action      : arg3,
            per_epoch   : arg4,
            pending     : arg5,
            eta_ms      : arg6,
        };
        emit<ExtAllowanceChangedEventV1>(v0);
    }

    public fun allowance_fields(arg0: &ExtAllowanceChangedEventV1) : (u8, u8, u64, u64, u64) {
        (arg0.kind, arg0.action, arg0.per_epoch, arg0.pending, arg0.eta_ms)
    }

    public(friend) fun fee_routed(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = ExtFeeRoutedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            amount      : arg2,
            kept        : arg3,
            to_stakers  : arg4,
            to_treasury : arg5,
            to_pool     : arg6,
        };
        emit<ExtFeeRoutedEventV1>(v0);
    }

    public(friend) fun fee_split(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: bool, arg3: u64, arg4: u64) {
        let v0 = ExtFeeSplitEventV1{
            exchange_id : arg0,
            witness     : arg1,
            inherit     : arg2,
            staker_bps  : arg3,
            pool_bps    : arg4,
        };
        emit<ExtFeeSplitEventV1>(v0);
    }

    public(friend) fun fresh_limits(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = ExtFreshLimitsEventV1{
            exchange_id      : arg0,
            max_age_ms       : arg1,
            max_note_age_ms  : arg2,
            short_gap_ms     : arg3,
            long_gap_ms      : arg4,
            short_margin_bps : arg5,
            long_margin_bps  : arg6,
        };
        emit<ExtFreshLimitsEventV1>(v0);
    }

    public fun fresh_limits_fields(arg0: &ExtFreshLimitsEventV1) : (u64, u64, u64, u64, u64, u64) {
        (arg0.max_age_ms, arg0.max_note_age_ms, arg0.short_gap_ms, arg0.long_gap_ms, arg0.short_margin_bps, arg0.long_margin_bps)
    }

    public(friend) fun gas_paid(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64) {
        let v0 = ExtGasPaidEventV1{
            exchange_id : arg0,
            witness     : arg1,
            amount      : arg2,
        };
        emit<ExtGasPaidEventV1>(v0);
    }

    public(friend) fun grant(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: bool) {
        let v0 = ExtGrantEventV1{
            exchange_id : arg0,
            witness     : arg1,
            kind        : arg2,
            owner       : arg3,
            basis       : arg4,
            amount      : arg5,
            epoch       : arg6,
            claimed     : arg7,
        };
        emit<ExtGrantEventV1>(v0);
    }

    public fun grant_fields(arg0: &ExtGrantEventV1) : (u8, address, u64, u64, bool) {
        (arg0.kind, arg0.owner, arg0.basis, arg0.amount, arg0.claimed)
    }

    public fun inner<T0: copy + drop>(arg0: &Event<T0>) : T0 {
        arg0.pos0
    }

    public(friend) fun queue_win(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = ExtQueueWinEventV1{
            exchange_id : arg0,
            witness     : arg1,
            decl_id     : arg2,
            account_id  : arg3,
            position_id : arg4,
            paid_now    : arg5,
            queued      : arg6,
        };
        emit<ExtQueueWinEventV1>(v0);
    }

    public fun queue_win_fields(arg0: &ExtQueueWinEventV1) : (u64, 0x2::object::ID, u64, u64, u64) {
        (arg0.decl_id, arg0.account_id, arg0.position_id, arg0.paid_now, arg0.queued)
    }

    public(friend) fun recapitalize(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = ExtRecapitalizeEventV1{
            exchange_id : arg0,
            amount      : arg1,
            tracked     : arg2,
            shortfall   : arg3,
        };
        emit<ExtRecapitalizeEventV1>(v0);
    }

    public fun recapitalize_fields(arg0: &ExtRecapitalizeEventV1) : (u64, u64, u64) {
        (arg0.amount, arg0.tracked, arg0.shortfall)
    }

    public(friend) fun referral_published(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: address, arg3: u64, arg4: 0x1::option::Option<0x2::object::ID>) {
        let v0 = ExtReferralPublishedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            who         : arg2,
            amount      : arg3,
            account_id  : arg4,
        };
        emit<ExtReferralPublishedEventV1>(v0);
    }

    public(friend) fun referral_staged(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: address, arg3: u64, arg4: address, arg5: u64, arg6: address, arg7: u64) {
        let v0 = ExtReferralStagedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            referee     : arg2,
            edge        : arg3,
            direct      : arg4,
            direct_amt  : arg5,
            grand       : arg6,
            grand_amt   : arg7,
        };
        emit<ExtReferralStagedEventV1>(v0);
    }

    public(friend) fun reserved(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64) {
        let v0 = ExtReservedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            amount      : arg2,
            tracked     : arg3,
        };
        emit<ExtReservedEventV1>(v0);
    }

    public(friend) fun retain(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = ExtRetainEventV1{
            exchange_id : arg0,
            witness     : arg1,
            action      : arg2,
            retain_bps  : arg3,
            until_ms    : arg4,
            eta_ms      : arg5,
        };
        emit<ExtRetainEventV1>(v0);
    }

    public fun routed_fields(arg0: &ExtFeeRoutedEventV1) : (u64, u64, u64, u64, u64) {
        (arg0.amount, arg0.kept, arg0.to_stakers, arg0.to_treasury, arg0.to_pool)
    }

    public(friend) fun settled(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: 0x1::option::Option<0x2::object::ID>, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let v0 = ExtSettledEventV1{
            exchange_id : arg0,
            witness     : arg1,
            account_id  : arg2,
            outcome     : arg3,
            stake       : arg4,
            net         : arg5,
            tracked     : arg6,
            fee         : arg7,
        };
        emit<ExtSettledEventV1>(v0);
    }

    public fun settled_fields(arg0: &ExtSettledEventV1) : (u8, u64, u64, u64, u64) {
        (arg0.outcome, arg0.stake, arg0.net, arg0.tracked, arg0.fee)
    }

    public(friend) fun stake_locked(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = ExtStakeLockedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            account_id  : arg2,
            stake       : arg3,
        };
        emit<ExtStakeLockedEventV1>(v0);
    }

    public(friend) fun unfunded(arg0: 0x2::object::ID, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64, arg4: 0x1::option::Option<0x2::object::ID>, arg5: u64, arg6: u64) {
        let v0 = ExtUnfundedEventV1{
            exchange_id : arg0,
            witness     : arg1,
            action      : arg2,
            decl_id     : arg3,
            account_id  : arg4,
            amount      : arg5,
            open_after  : arg6,
        };
        emit<ExtUnfundedEventV1>(v0);
    }

    public fun unfunded_fields(arg0: &ExtUnfundedEventV1) : (u8, u64, 0x1::option::Option<0x2::object::ID>, u64, u64) {
        (arg0.action, arg0.decl_id, arg0.account_id, arg0.amount, arg0.open_after)
    }

    // decompiled from Move bytecode v7
}

