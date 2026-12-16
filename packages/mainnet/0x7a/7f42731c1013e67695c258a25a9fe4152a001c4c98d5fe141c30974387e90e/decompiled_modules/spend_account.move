module 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::spend_account {
    struct Account<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        funds: 0x2::balance::Balance<T0>,
        next_policy_id: u64,
        paused: bool,
        revoked: bool,
    }

    struct PolicyTarget has copy, drop, store {
        target_hash: vector<u8>,
        recipient: address,
        max_per_payment: u64,
    }

    struct SpendPolicy has drop, store {
        id: u64,
        total_cap: u64,
        spent: u64,
        max_per_payment: u64,
        expires_at_ms: u64,
        paused: bool,
        revoked: bool,
        targets: vector<PolicyTarget>,
    }

    struct Grant<phantom T0> has key {
        id: 0x2::object::UID,
        account_id: 0x2::object::ID,
        owner: address,
        delegate: address,
        scope_kind: u8,
        policy_ids: vector<u64>,
        total_budget: 0x1::option::Option<u64>,
        total_spent: u64,
        max_per_payment: 0x1::option::Option<u64>,
        expires_at_ms: u64,
        paused: bool,
        revoked: bool,
    }

    struct ChallengeReplayKey has copy, drop, store {
        hash: vector<u8>,
    }

    struct ConsumedChallenge has drop, store {
        dummy_field: bool,
    }

    struct PoolCreated has copy, drop {
        pool: 0x2::object::ID,
        owner: address,
        funded: u64,
        coin_type: 0x1::ascii::String,
    }

    struct PoolToppedUp has copy, drop {
        pool: 0x2::object::ID,
        amount: u64,
        balance: u64,
    }

    struct PoolWithdrawn has copy, drop {
        pool: 0x2::object::ID,
        amount: u64,
        balance: u64,
    }

    struct PoolPauseSet has copy, drop {
        pool: 0x2::object::ID,
        paused: bool,
    }

    struct PoolRevoked has copy, drop {
        pool: 0x2::object::ID,
        refunded: u64,
    }

    struct PolicyCreated has copy, drop {
        pool: 0x2::object::ID,
        policy_id: u64,
        total_cap: u64,
        max_per_payment: u64,
        expires_at_ms: u64,
        target_count: u64,
    }

    struct PolicyPauseSet has copy, drop {
        pool: 0x2::object::ID,
        policy_id: u64,
        paused: bool,
    }

    struct PolicyRevoked has copy, drop {
        pool: 0x2::object::ID,
        policy_id: u64,
    }

    struct GrantCreated has copy, drop {
        grant: 0x2::object::ID,
        pool: 0x2::object::ID,
        owner: address,
        delegate: address,
        total_budget: 0x1::option::Option<u64>,
        max_per_payment: 0x1::option::Option<u64>,
        expires_at_ms: u64,
        policy_ids: vector<u64>,
        scope_kind: u8,
    }

    struct GrantPauseSet has copy, drop {
        grant: 0x2::object::ID,
        paused: bool,
    }

    struct GrantRevoked has copy, drop {
        grant: 0x2::object::ID,
    }

    struct GrantTightened has copy, drop {
        grant: 0x2::object::ID,
        total_budget: 0x1::option::Option<u64>,
        expires_at_ms: u64,
    }

    struct PaymentMade has copy, drop {
        pool: 0x2::object::ID,
        grant: 0x2::object::ID,
        policy_id: u64,
        target_hash: vector<u8>,
        payer: address,
        recipient: address,
        amount: u64,
        pool_remaining: u64,
        policy_spent: u64,
        session_spent: u64,
        challenge_id_hash: vector<u8>,
        terms_hash: vector<u8>,
        coin_type: 0x1::ascii::String,
    }

    struct RefundableSpendSettled has copy, drop {
        vault: 0x2::object::ID,
        pool: 0x2::object::ID,
        grant: 0x2::object::ID,
        policy_id: u64,
        target_hash: vector<u8>,
        payer: address,
        recipient: address,
        amount: u64,
        pool_remaining: u64,
        policy_spent: u64,
        session_spent: u64,
        challenge_id_hash: vector<u8>,
        terms_hash: vector<u8>,
        coin_type: 0x1::ascii::String,
    }

    public fun account_balance<T0>(arg0: &Account<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun account_owner<T0>(arg0: &Account<T0>) : address {
        arg0.owner
    }

    fun assert_not_expired(arg0: u64, arg1: &0x2::clock::Clock) {
        if (arg0 != 0) {
            assert!(0x2::clock::timestamp_ms(arg1) < arg0, 7);
        };
    }

    fun assert_open_recipient_scope<T0>(arg0: &Grant<T0>) {
        assert!(arg0.scope_kind == 1, 40);
        assert!(0x1::vector::is_empty<u64>(&arg0.policy_ids), 41);
        assert!(0x1::option::is_some<u64>(&arg0.total_budget), 41);
        assert!(0x1::option::is_some<u64>(&arg0.max_per_payment), 41);
    }

    fun assert_optional_cap(arg0: &0x1::option::Option<u64>) {
        if (0x1::option::is_some<u64>(arg0)) {
            assert!(*0x1::option::borrow<u64>(arg0) > 0, 18);
        };
    }

    fun assert_policy_scope<T0>(arg0: &Grant<T0>) {
        assert!(arg0.scope_kind == 0, 40);
        assert!(!0x1::vector::is_empty<u64>(&arg0.policy_ids), 41);
    }

    fun assert_within_caps(arg0: &0x1::option::Option<u64>, arg1: u64, arg2: &0x1::option::Option<u64>, arg3: u64) {
        if (0x1::option::is_some<u64>(arg2)) {
            assert!(arg3 <= *0x1::option::borrow<u64>(arg2), 35);
        };
        if (0x1::option::is_some<u64>(arg0)) {
            let v0 = *0x1::option::borrow<u64>(arg0);
            assert!(arg1 <= v0, 15);
            assert!(arg3 <= v0 - arg1, 15);
        };
    }

    fun borrow_policy_mut<T0>(arg0: &mut Account<T0>, arg1: u64) : &mut SpendPolicy {
        assert!(0x2::dynamic_field::exists<u64>(&arg0.id, arg1), 22);
        0x2::dynamic_field::borrow_mut<u64, SpendPolicy>(&mut arg0.id, arg1)
    }

    public fun can_grant_cover_amount<T0>(arg0: &Grant<T0>, arg1: u64, arg2: &0x2::clock::Clock) : bool {
        let v0 = if (arg0.revoked) {
            true
        } else if (arg0.paused) {
            true
        } else if (is_grant_expired<T0>(arg0, arg2)) {
            true
        } else {
            arg1 == 0
        };
        if (v0) {
            return false
        };
        if (0x1::option::is_some<u64>(&arg0.max_per_payment)) {
            if (arg1 > *0x1::option::borrow<u64>(&arg0.max_per_payment)) {
                return false
            };
        };
        if (0x1::option::is_some<u64>(&arg0.total_budget)) {
            if (arg1 > *0x1::option::borrow<u64>(&arg0.total_budget) - arg0.total_spent) {
                return false
            };
        };
        true
    }

    public fun create_account_limited<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposits_not_paused(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        let v1 = 0x2::coin::value<T0>(&arg1);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposit_within_limit<T0>(arg0, v1);
        let v2 = Account<T0>{
            id             : 0x2::object::new(arg2),
            owner          : v0,
            funds          : 0x2::coin::into_balance<T0>(arg1),
            next_policy_id : 1,
            paused         : false,
            revoked        : false,
        };
        let v3 = 0x2::object::id<Account<T0>>(&v2);
        let v4 = PoolCreated{
            pool      : v3,
            owner     : v0,
            funded    : v1,
            coin_type : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<PoolCreated>(v4);
        0x2::transfer::share_object<Account<T0>>(v2);
        v3
    }

    public fun create_open_recipient_grant<T0>(arg0: &Account<T0>, arg1: address, arg2: 0x1::option::Option<u64>, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(0x2::tx_context::sender(arg6) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        assert!(arg1 != @0x0, 20);
        assert!(0x1::option::is_some<u64>(&arg2), 41);
        assert!(0x1::option::is_some<u64>(&arg3), 41);
        assert!(*0x1::option::borrow<u64>(&arg2) > 0, 41);
        assert!(*0x1::option::borrow<u64>(&arg3) > 0, 41);
        if (arg4 != 0) {
            assert!(0x2::clock::timestamp_ms(arg5) < arg4, 7);
        };
        let v0 = Grant<T0>{
            id              : 0x2::object::new(arg6),
            account_id      : 0x2::object::id<Account<T0>>(arg0),
            owner           : arg0.owner,
            delegate        : arg1,
            scope_kind      : 1,
            policy_ids      : vector[],
            total_budget    : arg2,
            total_spent     : 0,
            max_per_payment : arg3,
            expires_at_ms   : arg4,
            paused          : false,
            revoked         : false,
        };
        let v1 = 0x2::object::id<Grant<T0>>(&v0);
        emit_grant_created<T0>(&v0, v1);
        0x2::transfer::share_object<Grant<T0>>(v0);
        v1
    }

    public fun create_policy_grant<T0>(arg0: &Account<T0>, arg1: address, arg2: 0x1::option::Option<u64>, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: vector<u64>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(0x2::tx_context::sender(arg6) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        assert!(arg1 != @0x0, 20);
        assert_optional_cap(&arg2);
        assert_optional_cap(&arg3);
        let v0 = Grant<T0>{
            id              : 0x2::object::new(arg6),
            account_id      : 0x2::object::id<Account<T0>>(arg0),
            owner           : arg0.owner,
            delegate        : arg1,
            scope_kind      : 0,
            policy_ids      : snapshot_policies<T0>(arg0, arg5),
            total_budget    : arg2,
            total_spent     : 0,
            max_per_payment : arg3,
            expires_at_ms   : arg4,
            paused          : false,
            revoked         : false,
        };
        let v1 = 0x2::object::id<Grant<T0>>(&v0);
        emit_grant_created<T0>(&v0, v1);
        0x2::transfer::share_object<Grant<T0>>(v0);
        v1
    }

    public fun create_spend_policy<T0>(arg0: &mut Account<T0>, arg1: vector<PolicyTarget>, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) : u64 {
        assert!(0x2::tx_context::sender(arg5) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        assert!(arg2 > 0, 18);
        assert!(arg3 > 0, 18);
        let v0 = 0x1::vector::length<PolicyTarget>(&arg1);
        assert!(v0 > 0, 27);
        assert!(v0 <= 32, 28);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = 0x1::vector::borrow<PolicyTarget>(&arg1, v1);
            assert!(0x1::vector::length<u8>(&v2.target_hash) == 32, 30);
            assert!(v2.recipient != @0x0, 19);
            assert!(v2.max_per_payment > 0, 18);
            let v3 = v1 + 1;
            while (v3 < v0) {
                assert!(0x1::vector::borrow<PolicyTarget>(&arg1, v3).target_hash != v2.target_hash, 29);
                v3 = v3 + 1;
            };
            v1 = v1 + 1;
        };
        let v4 = arg0.next_policy_id;
        arg0.next_policy_id = v4 + 1;
        let v5 = SpendPolicy{
            id              : v4,
            total_cap       : arg2,
            spent           : 0,
            max_per_payment : arg3,
            expires_at_ms   : arg4,
            paused          : false,
            revoked         : false,
            targets         : arg1,
        };
        0x2::dynamic_field::add<u64, SpendPolicy>(&mut arg0.id, v4, v5);
        let v6 = PolicyCreated{
            pool            : 0x2::object::id<Account<T0>>(arg0),
            policy_id       : v4,
            total_cap       : arg2,
            max_per_payment : arg3,
            expires_at_ms   : arg4,
            target_count    : v0,
        };
        0x2::event::emit<PolicyCreated>(v6);
        v4
    }

    fun dedupe_policy_ids(arg0: vector<u64>) : vector<u64> {
        let v0 = vector[];
        while (0x1::vector::length<u64>(&arg0) > 0) {
            let v1 = 0x1::vector::remove<u64>(&mut arg0, 0);
            if (!0x1::vector::contains<u64>(&v0, &v1)) {
                0x1::vector::push_back<u64>(&mut v0, v1);
            };
        };
        v0
    }

    fun emit_grant_created<T0>(arg0: &Grant<T0>, arg1: 0x2::object::ID) {
        let v0 = GrantCreated{
            grant           : arg1,
            pool            : arg0.account_id,
            owner           : arg0.owner,
            delegate        : arg0.delegate,
            total_budget    : arg0.total_budget,
            max_per_payment : arg0.max_per_payment,
            expires_at_ms   : arg0.expires_at_ms,
            policy_ids      : arg0.policy_ids,
            scope_kind      : arg0.scope_kind,
        };
        0x2::event::emit<GrantCreated>(v0);
    }

    fun emit_refundable_spend_settled<T0>(arg0: 0x2::object::ID, arg1: &Account<T0>, arg2: &Grant<T0>, arg3: u64, arg4: vector<u8>, arg5: address, arg6: u64, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::tx_context::TxContext) {
        let v0 = RefundableSpendSettled{
            vault             : arg0,
            pool              : 0x2::object::id<Account<T0>>(arg1),
            grant             : 0x2::object::id<Grant<T0>>(arg2),
            policy_id         : arg3,
            target_hash       : arg4,
            payer             : 0x2::tx_context::sender(arg11),
            recipient         : arg5,
            amount            : arg6,
            pool_remaining    : arg7,
            policy_spent      : arg8,
            session_spent     : arg2.total_spent,
            challenge_id_hash : arg9,
            terms_hash        : arg10,
            coin_type         : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<RefundableSpendSettled>(v0);
    }

    fun find_target(arg0: &SpendPolicy, arg1: &vector<u8>) : PolicyTarget {
        let v0 = 0;
        while (v0 < 0x1::vector::length<PolicyTarget>(&arg0.targets)) {
            let v1 = *0x1::vector::borrow<PolicyTarget>(&arg0.targets, v0);
            if (&v1.target_hash == arg1) {
                return v1
            };
            v0 = v0 + 1;
        };
        abort 31
    }

    public fun fund_account_limited<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut Account<T0>, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposits_not_paused(arg0);
        assert!(0x2::tx_context::sender(arg3) == arg1.owner, 1);
        assert!(!arg1.revoked, 4);
        let v0 = 0x2::coin::value<T0>(&arg2);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::assert_deposit_within_limit<T0>(arg0, 0x2::balance::value<T0>(&arg1.funds) + v0);
        0x2::balance::join<T0>(&mut arg1.funds, 0x2::coin::into_balance<T0>(arg2));
        let v1 = PoolToppedUp{
            pool    : 0x2::object::id<Account<T0>>(arg1),
            amount  : v0,
            balance : 0x2::balance::value<T0>(&arg1.funds),
        };
        0x2::event::emit<PoolToppedUp>(v1);
    }

    public fun grant_account_id<T0>(arg0: &Grant<T0>) : 0x2::object::ID {
        arg0.account_id
    }

    public fun grant_delegate<T0>(arg0: &Grant<T0>) : address {
        arg0.delegate
    }

    public fun grant_expires_at_ms<T0>(arg0: &Grant<T0>) : u64 {
        arg0.expires_at_ms
    }

    public fun grant_max_per_payment<T0>(arg0: &Grant<T0>) : 0x1::option::Option<u64> {
        arg0.max_per_payment
    }

    public fun grant_owner<T0>(arg0: &Grant<T0>) : address {
        arg0.owner
    }

    public fun grant_policy_ids<T0>(arg0: &Grant<T0>) : &vector<u64> {
        &arg0.policy_ids
    }

    public fun grant_remaining_budget<T0>(arg0: &Grant<T0>) : 0x1::option::Option<u64> {
        if (0x1::option::is_none<u64>(&arg0.total_budget)) {
            0x1::option::none<u64>()
        } else {
            0x1::option::some<u64>(*0x1::option::borrow<u64>(&arg0.total_budget) - arg0.total_spent)
        }
    }

    public fun grant_scope_kind<T0>(arg0: &Grant<T0>) : u8 {
        arg0.scope_kind
    }

    public fun grant_total_budget<T0>(arg0: &Grant<T0>) : 0x1::option::Option<u64> {
        arg0.total_budget
    }

    public fun grant_total_spent<T0>(arg0: &Grant<T0>) : u64 {
        arg0.total_spent
    }

    public fun has_account_consumed_challenge<T0>(arg0: &Account<T0>, arg1: vector<u8>) : bool {
        let v0 = ChallengeReplayKey{hash: arg1};
        0x2::dynamic_field::exists<ChallengeReplayKey>(&arg0.id, v0)
    }

    public fun has_policy<T0>(arg0: &Account<T0>, arg1: u64) : bool {
        0x2::dynamic_field::exists<u64>(&arg0.id, arg1)
    }

    public fun is_account_paused<T0>(arg0: &Account<T0>) : bool {
        arg0.paused
    }

    public fun is_account_revoked<T0>(arg0: &Account<T0>) : bool {
        arg0.revoked
    }

    public fun is_grant_expired<T0>(arg0: &Grant<T0>, arg1: &0x2::clock::Clock) : bool {
        arg0.expires_at_ms != 0 && 0x2::clock::timestamp_ms(arg1) >= arg0.expires_at_ms
    }

    public fun is_grant_paused<T0>(arg0: &Grant<T0>) : bool {
        arg0.paused
    }

    public fun is_grant_revoked<T0>(arg0: &Grant<T0>) : bool {
        arg0.revoked
    }

    public fun is_policy_paused<T0>(arg0: &Account<T0>, arg1: u64) : bool {
        0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).paused
    }

    public fun is_policy_revoked<T0>(arg0: &Account<T0>, arg1: u64) : bool {
        0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).revoked
    }

    public fun max_policies_per_grant() : u64 {
        16
    }

    public fun max_policy_targets() : u64 {
        32
    }

    public fun new_policy_target(arg0: vector<u8>, arg1: address, arg2: u64) : PolicyTarget {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 30);
        assert!(arg1 != @0x0, 19);
        assert!(arg2 > 0, 18);
        PolicyTarget{
            target_hash     : arg0,
            recipient       : arg1,
            max_per_payment : arg2,
        }
    }

    public fun next_policy_id<T0>(arg0: &Account<T0>) : u64 {
        arg0.next_policy_id
    }

    fun open_refund_vault_derived<T0>(arg0: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg1: 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::VaultKey, arg2: &Account<T0>, arg3: 0x2::coin::Coin<T0>, arg4: vector<u8>, arg5: address, arg6: &0x2::clock::Clock, arg7: u64, arg8: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig, arg9: u64, arg10: u64, arg11: vector<u8>) : 0x2::object::ID {
        let (v0, v1) = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::deadlines_from_windows(arg6, arg9, arg10);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::create_vault_derived<T0, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::VaultKey>(0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::registry_uid_mut(arg0), arg1, arg8, arg3, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::compute_payment_key(arg7, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::package_id(), b"delegate", arg4, arg2.owner, arg11), arg2.owner, arg5, arg7, v0, v1, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::config_arbiter_pubkey(arg8))
    }

    public fun pause_account<T0>(arg0: &mut Account<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        arg0.paused = true;
        let v0 = PoolPauseSet{
            pool   : 0x2::object::id<Account<T0>>(arg0),
            paused : true,
        };
        0x2::event::emit<PoolPauseSet>(v0);
    }

    public fun pause_grant<T0>(arg0: &mut Grant<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 6);
        arg0.paused = true;
        let v0 = GrantPauseSet{
            grant  : 0x2::object::id<Grant<T0>>(arg0),
            paused : true,
        };
        0x2::event::emit<GrantPauseSet>(v0);
    }

    public fun pause_policy<T0>(arg0: &mut Account<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        let v0 = borrow_policy_mut<T0>(arg0, arg1);
        assert!(!v0.revoked, 9);
        v0.paused = true;
        let v1 = PolicyPauseSet{
            pool      : 0x2::object::id<Account<T0>>(arg0),
            policy_id : arg1,
            paused    : true,
        };
        0x2::event::emit<PolicyPauseSet>(v1);
    }

    public fun policy_max_per_payment<T0>(arg0: &Account<T0>, arg1: u64) : u64 {
        0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).max_per_payment
    }

    public fun policy_spent<T0>(arg0: &Account<T0>, arg1: u64) : u64 {
        0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).spent
    }

    public fun policy_target_count<T0>(arg0: &Account<T0>, arg1: u64) : u64 {
        0x1::vector::length<PolicyTarget>(&0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).targets)
    }

    public fun policy_target_max<T0>(arg0: &Account<T0>, arg1: u64, arg2: vector<u8>) : u64 {
        let v0 = find_target(0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1), &arg2);
        v0.max_per_payment
    }

    public fun policy_target_recipient<T0>(arg0: &Account<T0>, arg1: u64, arg2: vector<u8>) : address {
        let v0 = find_target(0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1), &arg2);
        v0.recipient
    }

    public fun policy_total_cap<T0>(arg0: &Account<T0>, arg1: u64) : u64 {
        0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1).total_cap
    }

    fun resolve_policy_target<T0>(arg0: &Account<T0>, arg1: u64, arg2: &vector<u8>, arg3: u64) : (address, u64) {
        assert!(0x2::dynamic_field::exists<u64>(&arg0.id, arg1), 22);
        let v0 = 0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg1);
        assert!(!v0.revoked, 9);
        assert!(!v0.paused, 8);
        if (v0.expires_at_ms != 0) {
            assert!(arg3 < v0.expires_at_ms, 10);
        };
        let v1 = find_target(v0, arg2);
        (v1.recipient, v1.max_per_payment)
    }

    public fun resume_account<T0>(arg0: &mut Account<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        arg0.paused = false;
        let v0 = PoolPauseSet{
            pool   : 0x2::object::id<Account<T0>>(arg0),
            paused : false,
        };
        0x2::event::emit<PoolPauseSet>(v0);
    }

    public fun resume_grant<T0>(arg0: &mut Grant<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 6);
        arg0.paused = false;
        let v0 = GrantPauseSet{
            grant  : 0x2::object::id<Grant<T0>>(arg0),
            paused : false,
        };
        0x2::event::emit<GrantPauseSet>(v0);
    }

    public fun resume_policy<T0>(arg0: &mut Account<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        let v0 = borrow_policy_mut<T0>(arg0, arg1);
        assert!(!v0.revoked, 9);
        v0.paused = false;
        let v1 = PolicyPauseSet{
            pool      : 0x2::object::id<Account<T0>>(arg0),
            policy_id : arg1,
            paused    : false,
        };
        0x2::event::emit<PolicyPauseSet>(v1);
    }

    public fun revoke_account_and_refund_balance<T0>(arg0: &mut Account<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        arg0.revoked = true;
        arg0.paused = true;
        let v0 = PoolRevoked{
            pool     : 0x2::object::id<Account<T0>>(arg0),
            refunded : 0x2::balance::value<T0>(&arg0.funds),
        };
        0x2::event::emit<PoolRevoked>(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.funds), arg1), arg0.owner);
    }

    public fun revoke_grant<T0>(arg0: &mut Grant<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        assert!(!arg0.revoked, 6);
        arg0.revoked = true;
        arg0.paused = true;
        let v0 = GrantRevoked{grant: 0x2::object::id<Grant<T0>>(arg0)};
        0x2::event::emit<GrantRevoked>(v0);
    }

    public fun revoke_policy<T0>(arg0: &mut Account<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        let v0 = borrow_policy_mut<T0>(arg0, arg1);
        assert!(!v0.revoked, 9);
        v0.revoked = true;
        v0.paused = true;
        let v1 = PolicyRevoked{
            pool      : 0x2::object::id<Account<T0>>(arg0),
            policy_id : arg1,
        };
        0x2::event::emit<PolicyRevoked>(v1);
    }

    public fun scope_any_recipient() : u8 {
        1
    }

    public fun scope_policy() : u8 {
        0
    }

    public fun settle_any_recipient<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut Account<T0>, arg3: &mut Grant<T0>, arg4: address, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim(arg0, arg1, arg4, arg6, arg5, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg9, arg10);
        settle_open_recipient_payment_inner<T0>(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg10, arg11);
    }

    fun settle_any_recipient_debit_for_vault<T0>(arg0: &mut Account<T0>, arg1: &mut Grant<T0>, arg2: address, arg3: u64, arg4: vector<u8>, arg5: &vector<u8>, arg6: &vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, u64) {
        assert_open_recipient_scope<T0>(arg1);
        assert!(0x2::tx_context::sender(arg8) == arg1.delegate, 2);
        assert!(0x2::object::id<Account<T0>>(arg0) == arg1.account_id, 23);
        assert!(!arg0.revoked, 4);
        assert!(!arg0.paused, 3);
        assert!(!arg1.revoked, 6);
        assert!(!arg1.paused, 5);
        assert_not_expired(arg1.expires_at_ms, arg7);
        let v0 = 0x1::vector::length<u8>(&arg4);
        assert!(v0 > 0 && v0 <= 64, 21);
        let v1 = 0x1::vector::length<u8>(arg5);
        assert!(v1 > 0 && v1 <= 64, 21);
        assert!(0x1::vector::length<u8>(arg6) == 32, 30);
        assert!(arg2 != @0x0, 19);
        assert!(arg3 > 0, 17);
        let v2 = ChallengeReplayKey{hash: arg4};
        assert!(!0x2::dynamic_field::exists<ChallengeReplayKey>(&arg0.id, v2), 34);
        assert_within_caps(&arg1.total_budget, arg1.total_spent, &arg1.max_per_payment, arg3);
        assert!(arg3 <= 0x2::balance::value<T0>(&arg0.funds), 16);
        let v3 = ConsumedChallenge{dummy_field: false};
        0x2::dynamic_field::add<ChallengeReplayKey, ConsumedChallenge>(&mut arg0.id, v2, v3);
        arg1.total_spent = arg1.total_spent + arg3;
        (0x2::coin::take<T0>(&mut arg0.funds, arg3, arg8), 0x2::balance::value<T0>(&arg0.funds))
    }

    public fun settle_any_recipient_to_refund_vault<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut Account<T0>, arg3: &mut Grant<T0>, arg4: address, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: u64, arg12: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig, arg13: u64, arg14: u64, arg15: vector<u8>, arg16: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(arg4 != @0x0, 19);
        let v0 = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim_for_vault(arg0, arg1, arg4, arg6, arg5, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg9, arg10);
        let (v1, v2) = settle_any_recipient_debit_for_vault<T0>(arg2, arg3, arg4, arg5, arg6, &arg7, &arg8, arg10, arg16);
        let v3 = open_refund_vault_derived<T0>(arg1, v0, arg2, v1, arg7, arg4, arg10, arg11, arg12, arg13, arg14, arg15);
        emit_refundable_spend_settled<T0>(v3, arg2, arg3, 0, arg8, arg4, arg5, v2, 0, arg6, arg7, arg16);
        v3
    }

    fun settle_open_recipient_payment_inner<T0>(arg0: &mut Account<T0>, arg1: &mut Grant<T0>, arg2: address, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_open_recipient_scope<T0>(arg1);
        assert!(0x2::tx_context::sender(arg8) == arg1.delegate, 2);
        assert!(0x2::object::id<Account<T0>>(arg0) == arg1.account_id, 23);
        assert!(!arg0.revoked, 4);
        assert!(!arg0.paused, 3);
        assert!(!arg1.revoked, 6);
        assert!(!arg1.paused, 5);
        assert_not_expired(arg1.expires_at_ms, arg7);
        let v0 = 0x1::vector::length<u8>(&arg4);
        assert!(v0 > 0 && v0 <= 64, 21);
        let v1 = 0x1::vector::length<u8>(&arg5);
        assert!(v1 > 0 && v1 <= 64, 21);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 30);
        assert!(arg2 != @0x0, 19);
        assert!(arg3 > 0, 17);
        let v2 = ChallengeReplayKey{hash: arg4};
        assert!(!0x2::dynamic_field::exists<ChallengeReplayKey>(&arg0.id, v2), 34);
        assert_within_caps(&arg1.total_budget, arg1.total_spent, &arg1.max_per_payment, arg3);
        assert!(arg3 <= 0x2::balance::value<T0>(&arg0.funds), 16);
        let v3 = ConsumedChallenge{dummy_field: false};
        0x2::dynamic_field::add<ChallengeReplayKey, ConsumedChallenge>(&mut arg0.id, v2, v3);
        arg1.total_spent = arg1.total_spent + arg3;
        let v4 = PaymentMade{
            pool              : 0x2::object::id<Account<T0>>(arg0),
            grant             : 0x2::object::id<Grant<T0>>(arg1),
            policy_id         : 0,
            target_hash       : arg6,
            payer             : 0x2::tx_context::sender(arg8),
            recipient         : arg2,
            amount            : arg3,
            pool_remaining    : 0x2::balance::value<T0>(&arg0.funds),
            policy_spent      : 0,
            session_spent     : arg1.total_spent,
            challenge_id_hash : v2.hash,
            terms_hash        : arg5,
            coin_type         : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<PaymentMade>(v4);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, arg3, arg8), arg2);
    }

    public fun settle_policy<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut Account<T0>, arg3: &mut Grant<T0>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        let (v0, _) = resolve_policy_target<T0>(arg2, arg4, &arg5, 0x2::clock::timestamp_ms(arg10));
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim(arg0, arg1, v0, arg7, arg6, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg9, arg10);
        settle_policy_payment_inner<T0>(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg10, arg11);
    }

    fun settle_policy_debit_for_vault<T0>(arg0: &mut Account<T0>, arg1: &mut Grant<T0>, arg2: u64, arg3: &vector<u8>, arg4: u64, arg5: vector<u8>, arg6: &vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, address, u64, u64) {
        assert_policy_scope<T0>(arg1);
        assert!(0x2::tx_context::sender(arg8) == arg1.delegate, 2);
        assert!(0x2::object::id<Account<T0>>(arg0) == arg1.account_id, 23);
        assert!(!arg0.revoked, 4);
        assert!(!arg0.paused, 3);
        assert!(!arg1.revoked, 6);
        assert!(!arg1.paused, 5);
        assert_not_expired(arg1.expires_at_ms, arg7);
        assert!(0x1::vector::contains<u64>(&arg1.policy_ids, &arg2), 33);
        let v0 = 0x1::vector::length<u8>(&arg5);
        assert!(v0 > 0 && v0 <= 64, 21);
        let v1 = 0x1::vector::length<u8>(arg6);
        assert!(v1 > 0 && v1 <= 64, 21);
        assert!(0x1::vector::length<u8>(arg3) == 32, 30);
        assert!(arg4 > 0, 17);
        let v2 = ChallengeReplayKey{hash: arg5};
        assert!(!0x2::dynamic_field::exists<ChallengeReplayKey>(&arg0.id, v2), 34);
        let (v3, v4) = resolve_policy_target<T0>(arg0, arg2, arg3, 0x2::clock::timestamp_ms(arg7));
        let v5 = borrow_policy_mut<T0>(arg0, arg2);
        assert!(arg4 <= v5.max_per_payment, 13);
        assert!(arg4 <= v4, 32);
        assert!(v5.spent <= v5.total_cap, 14);
        assert!(arg4 <= v5.total_cap - v5.spent, 14);
        assert_within_caps(&arg1.total_budget, arg1.total_spent, &arg1.max_per_payment, arg4);
        assert!(arg4 <= 0x2::balance::value<T0>(&arg0.funds), 16);
        let v6 = ConsumedChallenge{dummy_field: false};
        0x2::dynamic_field::add<ChallengeReplayKey, ConsumedChallenge>(&mut arg0.id, v2, v6);
        let v7 = 0x2::coin::take<T0>(&mut arg0.funds, arg4, arg8);
        let v8 = borrow_policy_mut<T0>(arg0, arg2);
        v8.spent = v8.spent + arg4;
        arg1.total_spent = arg1.total_spent + arg4;
        (v7, v3, 0x2::balance::value<T0>(&arg0.funds), 0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg2).spent)
    }

    fun settle_policy_payment_inner<T0>(arg0: &mut Account<T0>, arg1: &mut Grant<T0>, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_policy_scope<T0>(arg1);
        assert!(0x2::tx_context::sender(arg8) == arg1.delegate, 2);
        assert!(0x2::object::id<Account<T0>>(arg0) == arg1.account_id, 23);
        assert!(!arg0.revoked, 4);
        assert!(!arg0.paused, 3);
        assert!(!arg1.revoked, 6);
        assert!(!arg1.paused, 5);
        assert_not_expired(arg1.expires_at_ms, arg7);
        assert!(0x1::vector::contains<u64>(&arg1.policy_ids, &arg2), 33);
        let v0 = 0x1::vector::length<u8>(&arg5);
        assert!(v0 > 0 && v0 <= 64, 21);
        let v1 = 0x1::vector::length<u8>(&arg6);
        assert!(v1 > 0 && v1 <= 64, 21);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 30);
        assert!(arg4 > 0, 17);
        let v2 = ChallengeReplayKey{hash: arg5};
        assert!(!0x2::dynamic_field::exists<ChallengeReplayKey>(&arg0.id, v2), 34);
        let (v3, v4) = resolve_policy_target<T0>(arg0, arg2, &arg3, 0x2::clock::timestamp_ms(arg7));
        let v5 = borrow_policy_mut<T0>(arg0, arg2);
        assert!(arg4 <= v5.max_per_payment, 13);
        assert!(arg4 <= v4, 32);
        assert!(v5.spent <= v5.total_cap, 14);
        assert!(arg4 <= v5.total_cap - v5.spent, 14);
        assert_within_caps(&arg1.total_budget, arg1.total_spent, &arg1.max_per_payment, arg4);
        assert!(arg4 <= 0x2::balance::value<T0>(&arg0.funds), 16);
        let v6 = ConsumedChallenge{dummy_field: false};
        0x2::dynamic_field::add<ChallengeReplayKey, ConsumedChallenge>(&mut arg0.id, v2, v6);
        let v7 = 0x2::coin::take<T0>(&mut arg0.funds, arg4, arg8);
        let v8 = borrow_policy_mut<T0>(arg0, arg2);
        v8.spent = v8.spent + arg4;
        arg1.total_spent = arg1.total_spent + arg4;
        let v9 = PaymentMade{
            pool              : 0x2::object::id<Account<T0>>(arg0),
            grant             : 0x2::object::id<Grant<T0>>(arg1),
            policy_id         : arg2,
            target_hash       : arg3,
            payer             : 0x2::tx_context::sender(arg8),
            recipient         : v3,
            amount            : arg4,
            pool_remaining    : 0x2::balance::value<T0>(&arg0.funds),
            policy_spent      : 0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, arg2).spent,
            session_spent     : arg1.total_spent,
            challenge_id_hash : v2.hash,
            terms_hash        : arg6,
            coin_type         : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<PaymentMade>(v9);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v7, v3);
    }

    public fun settle_policy_to_refund_vault<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: &mut Account<T0>, arg3: &mut Grant<T0>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: u64, arg12: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig, arg13: u64, arg14: u64, arg15: vector<u8>, arg16: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let (v0, _) = resolve_policy_target<T0>(arg2, arg4, &arg5, 0x2::clock::timestamp_ms(arg10));
        let v2 = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim_for_vault(arg0, arg1, v0, arg7, arg6, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg9, arg10);
        let (v3, v4, v5, v6) = settle_policy_debit_for_vault<T0>(arg2, arg3, arg4, &arg5, arg6, arg7, &arg8, arg10, arg16);
        let v7 = open_refund_vault_derived<T0>(arg1, v2, arg2, v3, arg8, v4, arg10, arg11, arg12, arg13, arg14, arg15);
        emit_refundable_spend_settled<T0>(v7, arg2, arg3, arg4, arg5, v4, arg6, v5, v6, arg7, arg8, arg16);
        v7
    }

    fun snapshot_policies<T0>(arg0: &Account<T0>, arg1: vector<u64>) : vector<u64> {
        assert!(0x1::vector::length<u64>(&arg1) > 0, 26);
        let v0 = dedupe_policy_ids(arg1);
        assert!(0x1::vector::length<u64>(&v0) <= 16, 43);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&v0)) {
            let v3 = *0x1::vector::borrow<u64>(&v0, v2);
            assert!(0x2::dynamic_field::exists<u64>(&arg0.id, v3), 22);
            let v4 = 0x2::dynamic_field::borrow<u64, SpendPolicy>(&arg0.id, v3);
            assert!(!v4.revoked, 9);
            let v5 = 0;
            while (v5 < 0x1::vector::length<PolicyTarget>(&v4.targets)) {
                let v6 = 0x1::vector::borrow<PolicyTarget>(&v4.targets, v5).target_hash;
                assert!(!vector_contains_bytes(&v1, &v6), 12);
                0x1::vector::push_back<vector<u8>>(&mut v1, v6);
                v5 = v5 + 1;
            };
            v2 = v2 + 1;
        };
        v0
    }

    public fun target_hash_length() : u64 {
        32
    }

    public fun tighten_grant_limits<T0>(arg0: &mut Grant<T0>, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 1);
        assert!(!arg0.revoked, 6);
        if (0x1::option::is_none<u64>(&arg0.total_budget)) {
            if (0x1::option::is_some<u64>(&arg1)) {
                let v0 = *0x1::option::borrow<u64>(&arg1);
                assert!(v0 >= arg0.total_spent, 25);
                assert!(v0 > 0 || arg0.total_spent == 0, 25);
            };
        } else {
            assert!(0x1::option::is_some<u64>(&arg1), 25);
            let v1 = *0x1::option::borrow<u64>(&arg1);
            assert!(v1 >= arg0.total_spent, 25);
            assert!(v1 <= *0x1::option::borrow<u64>(&arg0.total_budget), 25);
            assert!(v1 > 0 || arg0.total_spent == 0, 25);
        };
        if (arg0.expires_at_ms != 0) {
            assert!(arg2 != 0, 25);
            assert!(arg2 <= arg0.expires_at_ms, 25);
        };
        arg0.total_budget = arg1;
        arg0.expires_at_ms = arg2;
        let v2 = GrantTightened{
            grant         : 0x2::object::id<Grant<T0>>(arg0),
            total_budget  : arg1,
            expires_at_ms : arg2,
        };
        0x2::event::emit<GrantTightened>(v2);
    }

    fun vector_contains_bytes(arg0: &vector<vector<u8>>, arg1: &vector<u8>) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<vector<u8>>(arg0)) {
            if (0x1::vector::borrow<vector<u8>>(arg0, v0) == arg1) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun withdraw_to_owner<T0>(arg0: &mut Account<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(!arg0.revoked, 4);
        assert!(arg1 > 0, 17);
        assert!(arg1 <= 0x2::balance::value<T0>(&arg0.funds), 24);
        let v0 = PoolWithdrawn{
            pool    : 0x2::object::id<Account<T0>>(arg0),
            amount  : arg1,
            balance : 0x2::balance::value<T0>(&arg0.funds),
        };
        0x2::event::emit<PoolWithdrawn>(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, arg1, arg2), arg0.owner);
    }

    // decompiled from Move bytecode v7
}

