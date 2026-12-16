module 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::subscription {
    struct SubscriptionMandate<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        recipient: address,
        funds: 0x2::balance::Balance<T0>,
        amount_per_period: u64,
        period_ms: u64,
        period_count: u64,
        anchor_ms: u64,
        last_charged_period: 0x1::option::Option<u64>,
        paused: bool,
        cancelled: bool,
    }

    struct RefundTermsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RefundTerms has copy, drop, store {
        decide_window_ms: u64,
        refund_window_ms: u64,
    }

    struct MandateCreated has copy, drop {
        mandate: 0x2::object::ID,
        owner: address,
        recipient: address,
        funded: u64,
        amount_per_period: u64,
        period_ms: u64,
        period_count: u64,
        anchor_ms: u64,
        coin_type: 0x1::ascii::String,
    }

    struct PeriodCharged has copy, drop {
        mandate: 0x2::object::ID,
        charger: address,
        recipient: address,
        amount: u64,
        period_index: u64,
        remaining: u64,
        challenge_id_hash: vector<u8>,
        terms_hash: vector<u8>,
        coin_type: 0x1::ascii::String,
    }

    struct MandateToppedUp has copy, drop {
        mandate: 0x2::object::ID,
        amount: u64,
        balance: u64,
    }

    struct MandatePauseSet has copy, drop {
        mandate: 0x2::object::ID,
        paused: bool,
    }

    struct MandateCancelled has copy, drop {
        mandate: 0x2::object::ID,
        refunded: u64,
    }

    public fun balance<T0>(arg0: &SubscriptionMandate<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun amount_per_period<T0>(arg0: &SubscriptionMandate<T0>) : u64 {
        arg0.amount_per_period
    }

    public fun anchor_ms<T0>(arg0: &SubscriptionMandate<T0>) : u64 {
        arg0.anchor_ms
    }

    public fun cancel_and_refund<T0>(arg0: &mut SubscriptionMandate<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 2);
        assert!(!arg0.cancelled, 4);
        arg0.cancelled = true;
        arg0.paused = true;
        let v0 = MandateCancelled{
            mandate  : 0x2::object::id<SubscriptionMandate<T0>>(arg0),
            refunded : 0x2::balance::value<T0>(&arg0.funds),
        };
        0x2::event::emit<MandateCancelled>(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.funds), arg1), arg0.owner);
    }

    fun claim_period_marker<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &SubscriptionMandate<T0>, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg3);
        assert!(v0 > 0 && v0 <= 128, 15);
        let v1 = 0x1::hash::sha2_256(arg3);
        let v2 = b"recurring";
        let v3 = 0x2::object::id<SubscriptionMandate<T0>>(arg2);
        0x1::vector::append<u8>(&mut v2, 0x2::object::id_to_bytes(&v3));
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim_with_scope(arg0, arg1, arg2.recipient, v1, arg4, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg5, v2, arg6);
        v1
    }

    fun claim_period_vault_key<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &SubscriptionMandate<T0>, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) : 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::VaultKey {
        let v0 = 0x1::vector::length<u8>(&arg3);
        assert!(v0 > 0 && v0 <= 128, 15);
        let v1 = b"recurring";
        let v2 = 0x2::object::id<SubscriptionMandate<T0>>(arg2);
        0x1::vector::append<u8>(&mut v1, 0x2::object::id_to_bytes(&v2));
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim_with_scope_for_vault(arg0, arg1, arg2.recipient, 0x1::hash::sha2_256(arg3), arg4, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg5, v1, arg6)
    }

    fun create_mandate_inner<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : SubscriptionMandate<T0> {
        assert!(arg1 != @0x0, 7);
        assert!(arg1 != 0x2::tx_context::sender(arg6), 7);
        assert!(arg2 > 0, 6);
        assert!(arg3 > 0, 8);
        assert!(arg4 > 0, 9);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = SubscriptionMandate<T0>{
            id                  : 0x2::object::new(arg6),
            owner               : v0,
            recipient           : arg1,
            funds               : 0x2::coin::into_balance<T0>(arg0),
            amount_per_period   : arg2,
            period_ms           : arg3,
            period_count        : arg4,
            anchor_ms           : v1,
            last_charged_period : 0x1::option::none<u64>(),
            paused              : false,
            cancelled           : false,
        };
        let v3 = MandateCreated{
            mandate           : 0x2::object::id<SubscriptionMandate<T0>>(&v2),
            owner             : v0,
            recipient         : arg1,
            funded            : 0x2::coin::value<T0>(&arg0),
            amount_per_period : arg2,
            period_ms         : arg3,
            period_count      : arg4,
            anchor_ms         : v1,
            coin_type         : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<MandateCreated>(v3);
        v2
    }

    public fun create_refundable_subscription_limited<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: 0x2::coin::Coin<T0>, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposits_not_paused(arg0);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposit_within_limit<T0>(arg0, 0x2::coin::value<T0>(&arg1));
        let (_, _) = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::deadlines_from_windows(arg8, arg6, arg7);
        let v2 = create_mandate_inner<T0>(arg1, arg2, arg3, arg4, arg5, arg8, arg9);
        let v3 = RefundTermsKey{dummy_field: false};
        let v4 = RefundTerms{
            decide_window_ms : arg6,
            refund_window_ms : arg7,
        };
        0x2::dynamic_field::add<RefundTermsKey, RefundTerms>(&mut v2.id, v3, v4);
        0x2::transfer::share_object<SubscriptionMandate<T0>>(v2);
        0x2::object::id<SubscriptionMandate<T0>>(&v2)
    }

    public fun create_subscription_limited<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: 0x2::coin::Coin<T0>, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposits_not_paused(arg0);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposit_within_limit<T0>(arg0, 0x2::coin::value<T0>(&arg1));
        let v0 = create_mandate_inner<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        0x2::transfer::share_object<SubscriptionMandate<T0>>(v0);
        0x2::object::id<SubscriptionMandate<T0>>(&v0)
    }

    public fun fund_account_limited<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut SubscriptionMandate<T0>, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposits_not_paused(arg0);
        assert!(0x2::tx_context::sender(arg3) == arg1.owner, 2);
        assert!(!arg1.cancelled, 4);
        let v0 = 0x2::coin::value<T0>(&arg2);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposit_within_limit<T0>(arg0, 0x2::balance::value<T0>(&arg1.funds) + v0);
        0x2::balance::join<T0>(&mut arg1.funds, 0x2::coin::into_balance<T0>(arg2));
        let v1 = MandateToppedUp{
            mandate : 0x2::object::id<SubscriptionMandate<T0>>(arg1),
            amount  : v0,
            balance : 0x2::balance::value<T0>(&arg1.funds),
        };
        0x2::event::emit<MandateToppedUp>(v1);
    }

    public fun is_cancelled<T0>(arg0: &SubscriptionMandate<T0>) : bool {
        arg0.cancelled
    }

    public fun is_paused<T0>(arg0: &SubscriptionMandate<T0>) : bool {
        arg0.paused
    }

    public fun is_refundable<T0>(arg0: &SubscriptionMandate<T0>) : bool {
        let v0 = RefundTermsKey{dummy_field: false};
        0x2::dynamic_field::exists<RefundTermsKey>(&arg0.id, v0)
    }

    public fun last_charged_period<T0>(arg0: &SubscriptionMandate<T0>) : 0x1::option::Option<u64> {
        arg0.last_charged_period
    }

    public fun owner<T0>(arg0: &SubscriptionMandate<T0>) : address {
        arg0.owner
    }

    public fun pause<T0>(arg0: &mut SubscriptionMandate<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 2);
        assert!(!arg0.cancelled, 4);
        arg0.paused = true;
        let v0 = MandatePauseSet{
            mandate : 0x2::object::id<SubscriptionMandate<T0>>(arg0),
            paused  : true,
        };
        0x2::event::emit<MandatePauseSet>(v0);
    }

    public fun period_charged_challenge_id_hash(arg0: &PeriodCharged) : vector<u8> {
        arg0.challenge_id_hash
    }

    public fun period_count<T0>(arg0: &SubscriptionMandate<T0>) : u64 {
        arg0.period_count
    }

    public fun period_index_at(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg1 > 0, 8);
        assert!(arg2 >= arg0, 13);
        (arg2 - arg0) / arg1
    }

    public fun period_ms<T0>(arg0: &SubscriptionMandate<T0>) : u64 {
        arg0.period_ms
    }

    fun period_ready<T0>(arg0: &SubscriptionMandate<T0>, arg1: u64, arg2: &vector<u8>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : (u64, u64) {
        assert!(0x2::tx_context::sender(arg4) == arg0.recipient, 1);
        assert!(!arg0.cancelled, 4);
        assert!(!arg0.paused, 3);
        let v0 = 0x1::vector::length<u8>(arg2);
        assert!(v0 > 0 && v0 <= 64, 12);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        assert!(v1 >= arg0.anchor_ms, 13);
        let v2 = (v1 - arg0.anchor_ms) / arg0.period_ms;
        assert!(v2 < arg0.period_count, 11);
        if (0x1::option::is_some<u64>(&arg0.last_charged_period)) {
            assert!(v2 > *0x1::option::borrow<u64>(&arg0.last_charged_period), 10);
        };
        assert!(arg1 == arg0.amount_per_period, 14);
        assert!(arg1 > 0, 6);
        assert!(arg1 <= 0x2::balance::value<T0>(&arg0.funds), 5);
        (v2, arg1)
    }

    public fun recipient<T0>(arg0: &SubscriptionMandate<T0>) : address {
        arg0.recipient
    }

    public fun refund_decide_window_ms<T0>(arg0: &SubscriptionMandate<T0>) : 0x1::option::Option<u64> {
        let v0 = RefundTermsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RefundTermsKey>(&arg0.id, v0)) {
            let v2 = RefundTermsKey{dummy_field: false};
            0x1::option::some<u64>(0x2::dynamic_field::borrow<RefundTermsKey, RefundTerms>(&arg0.id, v2).decide_window_ms)
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun refund_window_ms<T0>(arg0: &SubscriptionMandate<T0>) : 0x1::option::Option<u64> {
        let v0 = RefundTermsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RefundTermsKey>(&arg0.id, v0)) {
            let v2 = RefundTermsKey{dummy_field: false};
            0x1::option::some<u64>(0x2::dynamic_field::borrow<RefundTermsKey, RefundTerms>(&arg0.id, v2).refund_window_ms)
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun resume<T0>(arg0: &mut SubscriptionMandate<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 2);
        assert!(!arg0.cancelled, 4);
        arg0.paused = false;
        let v0 = MandatePauseSet{
            mandate : 0x2::object::id<SubscriptionMandate<T0>>(arg0),
            paused  : false,
        };
        0x2::event::emit<MandatePauseSet>(v0);
    }

    public fun settle_period<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut SubscriptionMandate<T0>, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = period_ready<T0>(arg2, arg4, &arg6, arg7, arg8);
        assert!(!is_refundable<T0>(arg2), 17);
        if (0x1::option::is_some<u64>(&arg2.last_charged_period)) {
            0x1::option::swap<u64>(&mut arg2.last_charged_period, v0);
        } else {
            0x1::option::fill<u64>(&mut arg2.last_charged_period, v0);
        };
        let v2 = arg2.recipient;
        let v3 = PeriodCharged{
            mandate           : 0x2::object::id<SubscriptionMandate<T0>>(arg2),
            charger           : 0x2::tx_context::sender(arg8),
            recipient         : v2,
            amount            : v1,
            period_index      : v0,
            remaining         : 0x2::balance::value<T0>(&arg2.funds),
            challenge_id_hash : claim_period_marker<T0>(arg0, arg1, arg2, arg3, v1, arg5, arg7),
            terms_hash        : arg6,
            coin_type         : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<PeriodCharged>(v3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg2.funds, v1, arg8), v2);
    }

    public fun settle_period_to_refund_vault<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut SubscriptionMandate<T0>, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: u64, arg9: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let (v0, v1) = period_ready<T0>(arg2, arg4, &arg6, arg7, arg13);
        let v2 = v0;
        let v3 = RefundTermsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RefundTermsKey>(&arg2.id, v3), 18);
        let v4 = RefundTermsKey{dummy_field: false};
        let v5 = 0x2::dynamic_field::borrow<RefundTermsKey, RefundTerms>(&arg2.id, v4);
        assert!(arg10 == v5.decide_window_ms && arg11 == v5.refund_window_ms, 19);
        let v6 = v5.refund_window_ms;
        let v7 = claim_period_vault_key<T0>(arg0, arg1, arg2, arg3, v1, arg5, arg7);
        if (0x1::option::is_some<u64>(&arg2.last_charged_period)) {
            0x1::option::swap<u64>(&mut arg2.last_charged_period, v2);
        } else {
            0x1::option::fill<u64>(&mut arg2.last_charged_period, v2);
        };
        0x1::vector::append<u8>(&mut arg6, 0x2::bcs::to_bytes<u64>(&v2));
        let (v8, v9) = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::deadlines_from_windows(arg7, v5.decide_window_ms, v6);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::create_vault_derived<T0, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::VaultKey>(0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::registry_uid_mut(arg1), v7, arg9, 0x2::coin::take<T0>(&mut arg2.funds, v1, arg13), 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::compute_payment_key(arg8, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::package_id(), b"recurring", arg6, arg2.owner, arg12), arg2.owner, arg2.recipient, arg8, v8, v9, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::config_arbiter_pubkey(arg9))
    }

    // decompiled from Move bytecode v7
}

