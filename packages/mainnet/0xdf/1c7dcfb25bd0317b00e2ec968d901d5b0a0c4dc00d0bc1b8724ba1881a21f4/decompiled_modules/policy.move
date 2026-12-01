module 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::policy {
    struct Recent has copy, drop, store {
        intent_id: 0x2::object::ID,
        at_ms: u64,
        amount: u64,
    }

    struct PendingLimits has copy, drop, store {
        approval_threshold: u64,
        period_budget: u64,
        delay_ms: u64,
        ready_at_ms: u64,
    }

    struct Policy has key {
        id: 0x2::object::UID,
        version: u64,
        owner: address,
        agent: address,
        allowed_sellers: 0x2::vec_set::VecSet<0x2::object::ID>,
        approval_threshold: u64,
        recent: vector<Recent>,
        period_ms: u64,
        period_budget: u64,
        period_start_ms: u64,
        spent: u64,
        reserved: u64,
        revoked: bool,
        delay_ms: u64,
        pending_sellers: 0x2::vec_map::VecMap<0x2::object::ID, u64>,
        pending_limits: 0x1::option::Option<PendingLimits>,
        coins: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        pending_coins: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        previous_agent: 0x1::option::Option<address>,
    }

    struct PolicyCreated has copy, drop {
        policy_id: 0x2::object::ID,
        owner: address,
        agent: address,
    }

    struct PolicyRevoked has copy, drop {
        policy_id: 0x2::object::ID,
    }

    struct AgentRotated has copy, drop {
        policy_id: 0x2::object::ID,
        agent: address,
    }

    struct SellerAllowed has copy, drop {
        policy_id: 0x2::object::ID,
        seller_id: 0x2::object::ID,
        allowed: bool,
    }

    struct SellerProposed has copy, drop {
        policy_id: 0x2::object::ID,
        seller_id: 0x2::object::ID,
        ready_at_ms: u64,
    }

    struct LimitsChanged has copy, drop {
        policy_id: 0x2::object::ID,
        approval_threshold: u64,
        period_budget: u64,
        delay_ms: u64,
    }

    struct LimitsProposed has copy, drop {
        policy_id: 0x2::object::ID,
        approval_threshold: u64,
        period_budget: u64,
        delay_ms: u64,
        ready_at_ms: u64,
    }

    struct LimitsProposalCancelled has copy, drop {
        policy_id: 0x2::object::ID,
    }

    struct CoinAllowed has copy, drop {
        policy_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        allowed: bool,
    }

    struct CoinProposed has copy, drop {
        policy_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        ready_at_ms: u64,
    }

    struct BindingKey has copy, drop, store {
        coin: 0x1::type_name::TypeName,
    }

    struct Binding has drop, store {
        label: 0x1::string::String,
        used: 0x2::vec_set::VecSet<0x1::string::String>,
    }

    struct SingleCoinKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CountedFrom has copy, drop, store {
        intent_id: 0x2::object::ID,
    }

    struct SellerRule has copy, drop, store {
        cap: u64,
        count: u64,
        window_ms: u64,
    }

    struct PendingSellerRule has copy, drop, store {
        rule: SellerRule,
        clear: bool,
        ready_at_ms: u64,
    }

    struct SellerUse has copy, drop, store {
        intent_id: 0x2::object::ID,
        index: u64,
        at_ms: u64,
        amount: u64,
    }

    struct SellerRulesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingSellerRulesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SellerUsageKey has copy, drop, store {
        seller_id: 0x2::object::ID,
    }

    struct SellerRuleChanged has copy, drop {
        policy_id: 0x2::object::ID,
        seller_id: 0x2::object::ID,
        cap: u64,
        count: u64,
        window_ms: u64,
        cleared: bool,
    }

    struct SellerRuleProposed has copy, drop {
        policy_id: 0x2::object::ID,
        seller_id: 0x2::object::ID,
        cap: u64,
        count: u64,
        window_ms: u64,
        cleared: bool,
        ready_at_ms: u64,
    }

    struct SellerRuleProposalCancelled has copy, drop {
        policy_id: 0x2::object::ID,
        seller_id: 0x2::object::ID,
    }

    struct GuardiansKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingGuardianRemovalsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GuardianAdded has copy, drop {
        policy_id: 0x2::object::ID,
        guardian: address,
    }

    struct GuardianRemovalProposed has copy, drop {
        policy_id: 0x2::object::ID,
        guardian: address,
        ready_at_ms: u64,
    }

    struct GuardianRemovalCancelled has copy, drop {
        policy_id: 0x2::object::ID,
        guardian: address,
    }

    struct GuardianRemoved has copy, drop {
        policy_id: 0x2::object::ID,
        guardian: address,
    }

    struct GuardianActed has copy, drop {
        policy_id: 0x2::object::ID,
        guardian: address,
        action: u8,
        seller_id: 0x1::option::Option<0x2::object::ID>,
        budget: u64,
    }

    struct PausedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Paused has copy, drop, store {
        by: address,
        at_ms: u64,
    }

    struct AgentPaused has copy, drop {
        policy_id: 0x2::object::ID,
        by: address,
        at_ms: u64,
        role: u8,
    }

    struct AgentResumed has copy, drop {
        policy_id: 0x2::object::ID,
        by: address,
        at_ms: u64,
    }

    struct PausersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingPauserRemovalsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PauserAdded has copy, drop {
        policy_id: 0x2::object::ID,
        pauser: address,
        at_ms: u64,
    }

    struct PauserRemovalProposed has copy, drop {
        policy_id: 0x2::object::ID,
        pauser: address,
        ready_at_ms: u64,
    }

    struct PauserRemovalCancelled has copy, drop {
        policy_id: 0x2::object::ID,
        pauser: address,
    }

    struct PauserRemoved has copy, drop {
        policy_id: 0x2::object::ID,
        pauser: address,
    }

    struct LongCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LongHeldKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingLongCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingLongCap has copy, drop, store {
        cap: u64,
        ready_at_ms: u64,
    }

    struct LongCapChanged has copy, drop {
        policy_id: 0x2::object::ID,
        cap: u64,
    }

    struct LongCapProposed has copy, drop {
        policy_id: 0x2::object::ID,
        cap: u64,
        ready_at_ms: u64,
    }

    struct TallyRepair {
        policy_id: 0x2::object::ID,
        reserved: u64,
        long_held: u64,
        last: 0x1::option::Option<u256>,
    }

    struct TalliesRepaired has copy, drop {
        policy_id: 0x2::object::ID,
        reserved: u64,
        long_held: u64,
    }

    public(friend) fun spend_permit() : 0x2::allowance::SpendPermit<Policy> {
        0x2::allowance::spend_permit<Policy>(0x1::internal::permit<Policy>())
    }

    public fun new<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Policy {
        abort 63
    }

    public fun add_coin<T0>(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        abort 63
    }

    public fun version(arg0: &Policy) : u64 {
        arg0.version
    }

    public fun add_coin_v2<T0>(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg3: &0x2::coin_registry::Currency<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg5) == arg0.owner, 16);
        assert!(0x2::coin_registry::decimals<T0>(arg3) == 6, 100);
        assert!(!is_single_coin(arg0), 99);
        let v0 = 0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg2);
        assert!(0x2::allowance::funder(v0) == arg0.owner, 16);
        assert!(0x2::allowance::spender(v0) == 0x1::option::some<address>(arg0.agent), 18);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        assert!(!0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.coins, &v1) && !0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.pending_coins, &v1), 53);
        bind_allowance(arg0, v1, *0x2::allowance::name(0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg2)));
        0x2::allowance::issue<0x2::balance::Balance<T0>, Policy>(arg2, 0x2::allowance::settings_permit<Policy>(0x1::internal::permit<Policy>()), arg5);
        if (arg0.delay_ms == 0) {
            insert_coin(arg0, v1);
            return
        };
        let v2 = 0x2::clock::timestamp_ms(arg4) + arg0.delay_ms;
        0x2::vec_map::insert<0x1::type_name::TypeName, u64>(&mut arg0.pending_coins, v1, v2);
        let v3 = CoinProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            coin        : v1,
            ready_at_ms : v2,
        };
        0x2::event::emit<CoinProposed>(v3);
    }

    public fun add_guardian(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        let v0 = GuardiansKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<GuardiansKey>(&arg0.id, v0)) {
            let v1 = GuardiansKey{dummy_field: false};
            0x2::dynamic_field::add<GuardiansKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v1, 0x2::vec_set::empty<address>());
        };
        let v2 = guardian_removal_ready_at(arg0, arg1);
        if (0x1::option::is_some<u64>(&v2)) {
            let v3 = PendingGuardianRemovalsKey{dummy_field: false};
            let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v3), &arg1);
            let v6 = GuardianRemovalCancelled{
                policy_id : 0x2::object::id<Policy>(arg0),
                guardian  : arg1,
            };
            0x2::event::emit<GuardianRemovalCancelled>(v6);
        };
        let v7 = GuardiansKey{dummy_field: false};
        let v8 = 0x2::dynamic_field::borrow_mut<GuardiansKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v7);
        if (0x2::vec_set::contains<address>(v8, &arg1)) {
            return
        };
        0x2::vec_set::insert<address>(v8, arg1);
        let v9 = GuardianAdded{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : arg1,
        };
        0x2::event::emit<GuardianAdded>(v9);
    }

    public fun add_pauser(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: address, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        let v0 = PausersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PausersKey>(&arg0.id, v0)) {
            let v1 = PausersKey{dummy_field: false};
            0x2::dynamic_field::add<PausersKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v1, 0x2::vec_set::empty<address>());
        };
        let v2 = pauser_removal_ready_at(arg0, arg2);
        if (0x1::option::is_some<u64>(&v2)) {
            let v3 = PendingPauserRemovalsKey{dummy_field: false};
            let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v3), &arg2);
            let v6 = PauserRemovalCancelled{
                policy_id : 0x2::object::id<Policy>(arg0),
                pauser    : arg2,
            };
            0x2::event::emit<PauserRemovalCancelled>(v6);
        };
        let v7 = PausersKey{dummy_field: false};
        let v8 = 0x2::dynamic_field::borrow_mut<PausersKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v7);
        if (0x2::vec_set::contains<address>(v8, &arg2)) {
            return
        };
        assert!(0x2::vec_set::size<address>(v8) < 10, 90);
        0x2::vec_set::insert<address>(v8, arg2);
        let v9 = PauserAdded{
            policy_id : 0x2::object::id<Policy>(arg0),
            pauser    : arg2,
            at_ms     : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<PauserAdded>(v9);
    }

    fun add_seller(arg0: &mut Policy, arg1: 0x2::object::ID) {
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_sellers, arg1);
        let v0 = SellerAllowed{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
            allowed   : true,
        };
        0x2::event::emit<SellerAllowed>(v0);
    }

    public fun agent(arg0: &Policy) : address {
        arg0.agent
    }

    public fun allow_seller(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_sellers, &arg2)) {
            return
        };
        if (arg0.delay_ms == 0) {
            add_seller(arg0, arg2);
            return
        };
        let v0 = 0x2::clock::timestamp_ms(arg3) + arg0.delay_ms;
        if (0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.pending_sellers, &arg2)) {
            return
        };
        0x2::vec_map::insert<0x2::object::ID, u64>(&mut arg0.pending_sellers, arg2, v0);
        let v1 = SellerProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            seller_id   : arg2,
            ready_at_ms : v0,
        };
        0x2::event::emit<SellerProposed>(v1);
    }

    public fun approval_threshold(arg0: &Policy) : u64 {
        arg0.approval_threshold
    }

    public(friend) fun assert_allowance<T0>(arg0: &Policy, arg1: &0x2::allowance::Allowance<0x2::balance::Balance<T0>>) {
        let v0 = 0x2::allowance::allowance_settings<0x2::balance::Balance<T0>>(arg1);
        assert!(0x2::allowance::funder(v0) == arg0.owner, 17);
        let v1 = 0x2::allowance::spender(v0);
        assert!(0x1::option::contains<address>(&v1, &arg0.agent), 17);
        let v2 = 0x2::allowance::app(v0);
        let v3 = 0x1::type_name::with_defining_ids<Policy>();
        assert!(0x1::option::contains<0x1::type_name::TypeName>(&v2, &v3), 17);
        assert_coin<T0>(arg0);
        assert_bound<T0>(arg0, arg1);
    }

    fun assert_bound<T0>(arg0: &Policy, arg1: &0x2::allowance::Allowance<0x2::balance::Balance<T0>>) {
        let v0 = BindingKey{coin: 0x1::type_name::with_defining_ids<T0>()};
        if (0x2::dynamic_field::exists_<BindingKey>(&arg0.id, v0)) {
            assert!(0x2::allowance::name(0x2::allowance::allowance_settings<0x2::balance::Balance<T0>>(arg1)) == &0x2::dynamic_field::borrow<BindingKey, Binding>(&arg0.id, v0).label, 17);
        };
    }

    public(friend) fun assert_can_spend(arg0: &Policy, arg1: address) {
        assert!(arg0.agent == arg1, 10);
        assert!(!arg0.revoked, 11);
        assert_not_paused(arg0);
    }

    public(friend) fun assert_coin<T0>(arg0: &Policy) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.coins, &v0), 52);
    }

    fun assert_guardian(arg0: &Policy, arg1: &0x2::tx_context::TxContext) {
        assert!(is_guardian(arg0, 0x2::tx_context::sender(arg1)), 74);
    }

    public(friend) fun assert_not_paused(arg0: &Policy) {
        assert!(!is_paused(arg0), 89);
    }

    public(friend) fun assert_seller_allowed(arg0: &Policy, arg1: 0x2::object::ID) {
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_sellers, &arg1), 14);
    }

    public fun begin_repair(arg0: &Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::tx_context::TxContext) : TallyRepair {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        TallyRepair{
            policy_id : 0x2::object::id<Policy>(arg0),
            reserved  : 0,
            long_held : 0,
            last      : 0x1::option::none<u256>(),
        }
    }

    fun bind_allowance(arg0: &mut Policy, arg1: 0x1::type_name::TypeName, arg2: 0x1::string::String) {
        let v0 = BindingKey{coin: arg1};
        if (0x2::dynamic_field::exists_<BindingKey>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow_mut<BindingKey, Binding>(&mut arg0.id, v0);
            assert!(!0x2::vec_set::contains<0x1::string::String>(&v1.used, &arg2), 64);
            0x2::vec_set::insert<0x1::string::String>(&mut v1.used, arg2);
            v1.label = arg2;
        } else {
            let v2 = Binding{
                label : arg2,
                used  : 0x2::vec_set::singleton<0x1::string::String>(arg2),
            };
            0x2::dynamic_field::add<BindingKey, Binding>(&mut arg0.id, v0, v2);
        };
    }

    public fun bound_label<T0>(arg0: &Policy) : 0x1::option::Option<0x1::string::String> {
        let v0 = BindingKey{coin: 0x1::type_name::with_defining_ids<T0>()};
        if (0x2::dynamic_field::exists_<BindingKey>(&arg0.id, v0)) {
            0x1::option::some<0x1::string::String>(0x2::dynamic_field::borrow<BindingKey, Binding>(&arg0.id, v0).label)
        } else {
            0x1::option::none<0x1::string::String>()
        }
    }

    public fun cancel_limits(arg0: &mut Policy, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 16);
        if (0x1::option::is_none<PendingLimits>(&arg0.pending_limits)) {
            return
        };
        arg0.pending_limits = 0x1::option::none<PendingLimits>();
        let v0 = LimitsProposalCancelled{policy_id: 0x2::object::id<Policy>(arg0)};
        0x2::event::emit<LimitsProposalCancelled>(v0);
    }

    public fun cancel_remove_guardian(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        let v0 = guardian_removal_ready_at(arg0, arg1);
        if (0x1::option::is_none<u64>(&v0)) {
            return
        };
        let v1 = PendingGuardianRemovalsKey{dummy_field: false};
        let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1), &arg1);
        let v4 = GuardianRemovalCancelled{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : arg1,
        };
        0x2::event::emit<GuardianRemovalCancelled>(v4);
    }

    public fun cancel_remove_pauser(arg0: &mut Policy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        let v0 = pauser_removal_ready_at(arg0, arg1);
        if (0x1::option::is_none<u64>(&v0)) {
            return
        };
        let v1 = PendingPauserRemovalsKey{dummy_field: false};
        let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1), &arg1);
        let v4 = PauserRemovalCancelled{
            policy_id : 0x2::object::id<Policy>(arg0),
            pauser    : arg1,
        };
        0x2::event::emit<PauserRemovalCancelled>(v4);
    }

    public fun cancel_seller_rule(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        let v0 = pending_seller_rule(arg0, arg1);
        if (0x1::option::is_none<PendingSellerRule>(&v0)) {
            return
        };
        drop_pending_rule(arg0, arg1);
        let v1 = SellerRuleProposalCancelled{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
        };
        0x2::event::emit<SellerRuleProposalCancelled>(v1);
    }

    public fun clear_seller_rule(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        drop_pending_rule(arg0, arg2);
        let v0 = seller_rule(arg0, arg2);
        if (0x1::option::is_none<SellerRule>(&v0)) {
            return
        };
        let v1 = PendingSellerRule{
            rule        : 0x1::option::destroy_some<SellerRule>(v0),
            clear       : true,
            ready_at_ms : 0,
        };
        propose_rule(arg0, arg2, v1, arg3);
    }

    public fun coin_ready_at<T0>(arg0: &Policy) : 0x1::option::Option<u64> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.pending_coins, &v0)) {
            0x1::option::some<u64>(*0x2::vec_map::get<0x1::type_name::TypeName, u64>(&arg0.pending_coins, &v0))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun coins(arg0: &Policy) : vector<0x1::type_name::TypeName> {
        0x2::vec_set::into_keys<0x1::type_name::TypeName>(arg0.coins)
    }

    public fun create<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        abort 63
    }

    public fun create_single<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = new_single<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        share(v0);
        0x2::object::id<Policy>(&v0)
    }

    public fun create_v2<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::coin_registry::Currency<T0>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = new_v2<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        share(v0);
        0x2::object::id<Policy>(&v0)
    }

    fun cutoff(arg0: &0x2::clock::Clock) : u64 {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        if (v0 > 86400000) {
            v0 - 86400000
        } else {
            0
        }
    }

    public fun delay_ms(arg0: &Policy) : u64 {
        arg0.delay_ms
    }

    public fun disallow_seller(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 16);
        if (0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.pending_sellers, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, u64>(&mut arg0.pending_sellers, &arg1);
        };
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_sellers, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.allowed_sellers, &arg1);
        };
        let v2 = SellerAllowed{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
            allowed   : false,
        };
        0x2::event::emit<SellerAllowed>(v2);
    }

    fun drop_guardian(arg0: &mut Policy, arg1: address) {
        let v0 = guardian_removal_ready_at(arg0, arg1);
        if (0x1::option::is_some<u64>(&v0)) {
            let v1 = PendingGuardianRemovalsKey{dummy_field: false};
            let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1), &arg1);
        };
        let v4 = GuardiansKey{dummy_field: false};
        0x2::vec_set::remove<address>(0x2::dynamic_field::borrow_mut<GuardiansKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v4), &arg1);
        let v5 = GuardianRemoved{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : arg1,
        };
        0x2::event::emit<GuardianRemoved>(v5);
    }

    fun drop_pauser(arg0: &mut Policy, arg1: address) {
        let v0 = pauser_removal_ready_at(arg0, arg1);
        if (0x1::option::is_some<u64>(&v0)) {
            let v1 = PendingPauserRemovalsKey{dummy_field: false};
            let (_, _) = 0x2::vec_map::remove<address, u64>(0x2::dynamic_field::borrow_mut<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1), &arg1);
        };
        let v4 = PausersKey{dummy_field: false};
        0x2::vec_set::remove<address>(0x2::dynamic_field::borrow_mut<PausersKey, 0x2::vec_set::VecSet<address>>(&mut arg0.id, v4), &arg1);
        let v5 = PauserRemoved{
            policy_id : 0x2::object::id<Policy>(arg0),
            pauser    : arg1,
        };
        0x2::event::emit<PauserRemoved>(v5);
    }

    fun drop_pending_long_cap(arg0: &mut Policy) {
        let v0 = PendingLongCapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingLongCapKey>(&arg0.id, v0)) {
            let v1 = PendingLongCapKey{dummy_field: false};
            0x2::dynamic_field::remove<PendingLongCapKey, PendingLongCap>(&mut arg0.id, v1);
        };
    }

    fun drop_pending_rule(arg0: &mut Policy, arg1: 0x2::object::ID) {
        let v0 = PendingSellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingSellerRulesKey>(&arg0.id, v0)) {
            return
        };
        let v1 = PendingSellerRulesKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow_mut<PendingSellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, PendingSellerRule>>(&mut arg0.id, v1);
        if (0x2::vec_map::contains<0x2::object::ID, PendingSellerRule>(v2, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, PendingSellerRule>(v2, &arg1);
        };
    }

    fun emit_limits(arg0: &Policy) {
        let v0 = LimitsChanged{
            policy_id          : 0x2::object::id<Policy>(arg0),
            approval_threshold : arg0.approval_threshold,
            period_budget      : arg0.period_budget,
            delay_ms           : arg0.delay_ms,
        };
        0x2::event::emit<LimitsChanged>(v0);
    }

    public fun finalize_coin<T0>(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.pending_coins, &v0), 51);
        let (_, v2) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(&mut arg0.pending_coins, &v0);
        assert!(0x2::clock::timestamp_ms(arg2) >= v2, 50);
        insert_coin(arg0, v0);
    }

    public fun finalize_limits(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x1::option::is_some<PendingLimits>(&arg0.pending_limits), 51);
        let v0 = 0x1::option::extract<PendingLimits>(&mut arg0.pending_limits);
        assert!(0x2::clock::timestamp_ms(arg2) >= v0.ready_at_ms, 50);
        arg0.approval_threshold = v0.approval_threshold;
        arg0.period_budget = v0.period_budget;
        arg0.delay_ms = v0.delay_ms;
        emit_limits(arg0);
    }

    public fun finalize_long_cap(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = pending_long_cap(arg0);
        assert!(0x1::option::is_some<PendingLongCap>(&v0), 51);
        let v1 = 0x1::option::destroy_some<PendingLongCap>(v0);
        assert!(0x2::clock::timestamp_ms(arg2) >= v1.ready_at_ms, 50);
        drop_pending_long_cap(arg0);
        let v2 = LongCapKey{dummy_field: false};
        put_u64(arg0, v2, v1.cap);
        let v3 = LongCapChanged{
            policy_id : 0x2::object::id<Policy>(arg0),
            cap       : v1.cap,
        };
        0x2::event::emit<LongCapChanged>(v3);
    }

    public fun finalize_remove_guardian(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: address, arg3: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = guardian_removal_ready_at(arg0, arg2);
        assert!(0x1::option::is_some<u64>(&v0), 51);
        assert!(0x2::clock::timestamp_ms(arg3) >= 0x1::option::destroy_some<u64>(v0), 50);
        drop_guardian(arg0, arg2);
    }

    public fun finalize_remove_pauser(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: address, arg3: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = pauser_removal_ready_at(arg0, arg2);
        assert!(0x1::option::is_some<u64>(&v0), 51);
        assert!(0x2::clock::timestamp_ms(arg3) >= 0x1::option::destroy_some<u64>(v0), 50);
        drop_pauser(arg0, arg2);
    }

    public fun finalize_seller(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.pending_sellers, &arg2), 51);
        let (_, v1) = 0x2::vec_map::remove<0x2::object::ID, u64>(&mut arg0.pending_sellers, &arg2);
        assert!(0x2::clock::timestamp_ms(arg3) >= v1, 50);
        add_seller(arg0, arg2);
    }

    public fun finalize_seller_rule(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = pending_seller_rule(arg0, arg2);
        assert!(0x1::option::is_some<PendingSellerRule>(&v0), 51);
        let v1 = 0x1::option::destroy_some<PendingSellerRule>(v0);
        assert!(0x2::clock::timestamp_ms(arg3) >= v1.ready_at_ms, 50);
        drop_pending_rule(arg0, arg2);
        if (v1.clear) {
            remove_rule(arg0, arg2);
        } else {
            put_rule(arg0, arg2, v1.rule);
        };
    }

    public fun finish_repair(arg0: TallyRepair, arg1: &mut Policy, arg2: &0x2::tx_context::TxContext) {
        let TallyRepair {
            policy_id : v0,
            reserved  : v1,
            long_held : v2,
            last      : _,
        } = arg0;
        assert!(v0 == 0x2::object::id<Policy>(arg1), 103);
        assert!(0x2::tx_context::sender(arg2) == arg1.owner, 16);
        arg1.reserved = v1;
        put_held(arg1, v2);
        let v4 = TalliesRepaired{
            policy_id : v0,
            reserved  : v1,
            long_held : v2,
        };
        0x2::event::emit<TalliesRepaired>(v4);
    }

    fun forget_counted_from(arg0: &mut Policy, arg1: 0x2::object::ID) {
        let v0 = CountedFrom{intent_id: arg1};
        if (0x2::dynamic_field::exists_<CountedFrom>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<CountedFrom, u64>(&mut arg0.id, v0);
        };
    }

    public fun guardian_cancel_pending(arg0: &mut Policy, arg1: &0x2::tx_context::TxContext) {
        assert_guardian(arg0, arg1);
        let v0 = 0x2::object::id<Policy>(arg0);
        if (0x1::option::is_some<PendingLimits>(&arg0.pending_limits)) {
            arg0.pending_limits = 0x1::option::none<PendingLimits>();
            let v1 = LimitsProposalCancelled{policy_id: v0};
            0x2::event::emit<LimitsProposalCancelled>(v1);
        };
        arg0.pending_sellers = 0x2::vec_map::empty<0x2::object::ID, u64>();
        arg0.pending_coins = 0x2::vec_map::empty<0x1::type_name::TypeName, u64>();
        drop_pending_long_cap(arg0);
        let v2 = PendingSellerRulesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingSellerRulesKey>(&arg0.id, v2)) {
            let v3 = PendingSellerRulesKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::remove<PendingSellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, PendingSellerRule>>(&mut arg0.id, v3);
            let v5 = 0x2::vec_map::keys<0x2::object::ID, PendingSellerRule>(&v4);
            0x1::vector::reverse<0x2::object::ID>(&mut v5);
            let v6 = 0;
            while (v6 < 0x1::vector::length<0x2::object::ID>(&v5)) {
                let v7 = SellerRuleProposalCancelled{
                    policy_id : v0,
                    seller_id : 0x1::vector::pop_back<0x2::object::ID>(&mut v5),
                };
                0x2::event::emit<SellerRuleProposalCancelled>(v7);
                v6 = v6 + 1;
            };
            0x1::vector::destroy_empty<0x2::object::ID>(v5);
        };
        let v8 = GuardianActed{
            policy_id : v0,
            guardian  : 0x2::tx_context::sender(arg1),
            action    : 3,
            seller_id : 0x1::option::none<0x2::object::ID>(),
            budget    : 0,
        };
        0x2::event::emit<GuardianActed>(v8);
    }

    public fun guardian_disallow_seller(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert_guardian(arg0, arg2);
        if (0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.pending_sellers, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, u64>(&mut arg0.pending_sellers, &arg1);
        };
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_sellers, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.allowed_sellers, &arg1);
        };
        let v2 = SellerAllowed{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
            allowed   : false,
        };
        0x2::event::emit<SellerAllowed>(v2);
        let v3 = GuardianActed{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : 0x2::tx_context::sender(arg2),
            action    : 2,
            seller_id : 0x1::option::some<0x2::object::ID>(arg1),
            budget    : 0,
        };
        0x2::event::emit<GuardianActed>(v3);
    }

    public fun guardian_lower_budget(arg0: &mut Policy, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_guardian(arg0, arg2);
        assert!(arg1 <= arg0.period_budget, 75);
        arg0.period_budget = arg1;
        if (0x1::option::is_some<PendingLimits>(&arg0.pending_limits)) {
            arg0.pending_limits = 0x1::option::none<PendingLimits>();
            let v0 = LimitsProposalCancelled{policy_id: 0x2::object::id<Policy>(arg0)};
            0x2::event::emit<LimitsProposalCancelled>(v0);
        };
        emit_limits(arg0);
        let v1 = GuardianActed{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : 0x2::tx_context::sender(arg2),
            action    : 4,
            seller_id : 0x1::option::none<0x2::object::ID>(),
            budget    : arg1,
        };
        0x2::event::emit<GuardianActed>(v1);
    }

    public fun guardian_removal_ready_at(arg0: &Policy, arg1: address) : 0x1::option::Option<u64> {
        let v0 = PendingGuardianRemovalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingGuardianRemovalsKey>(&arg0.id, v0)) {
            return 0x1::option::none<u64>()
        };
        let v1 = PendingGuardianRemovalsKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&arg0.id, v1);
        if (0x2::vec_map::contains<address, u64>(v2, &arg1)) {
            0x1::option::some<u64>(*0x2::vec_map::get<address, u64>(v2, &arg1))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun guardian_revoke(arg0: &mut Policy, arg1: &0x2::tx_context::TxContext) {
        assert_guardian(arg0, arg1);
        arg0.revoked = true;
        let v0 = PolicyRevoked{policy_id: 0x2::object::id<Policy>(arg0)};
        0x2::event::emit<PolicyRevoked>(v0);
        let v1 = GuardianActed{
            policy_id : 0x2::object::id<Policy>(arg0),
            guardian  : 0x2::tx_context::sender(arg1),
            action    : 1,
            seller_id : 0x1::option::none<0x2::object::ID>(),
            budget    : 0,
        };
        0x2::event::emit<GuardianActed>(v1);
    }

    public fun guardians(arg0: &Policy) : vector<address> {
        let v0 = GuardiansKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<GuardiansKey>(&arg0.id, v0)) {
            return vector[]
        };
        let v1 = GuardiansKey{dummy_field: false};
        *0x2::vec_set::keys<address>(0x2::dynamic_field::borrow<GuardiansKey, 0x2::vec_set::VecSet<address>>(&arg0.id, v1))
    }

    public fun has_coin<T0>(arg0: &Policy) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.coins, &v0)
    }

    fun insert_coin(arg0: &mut Policy, arg1: 0x1::type_name::TypeName) {
        0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.coins, arg1);
        let v0 = CoinAllowed{
            policy_id : 0x2::object::id<Policy>(arg0),
            coin      : arg1,
            allowed   : true,
        };
        0x2::event::emit<CoinAllowed>(v0);
    }

    public fun is_guardian(arg0: &Policy, arg1: address) : bool {
        let v0 = GuardiansKey{dummy_field: false};
        if (0x2::dynamic_field::exists<GuardiansKey>(&arg0.id, v0)) {
            let v2 = GuardiansKey{dummy_field: false};
            0x2::vec_set::contains<address>(0x2::dynamic_field::borrow<GuardiansKey, 0x2::vec_set::VecSet<address>>(&arg0.id, v2), &arg1)
        } else {
            false
        }
    }

    public fun is_paused(arg0: &Policy) : bool {
        let v0 = PausedKey{dummy_field: false};
        0x2::dynamic_field::exists<PausedKey>(&arg0.id, v0)
    }

    public fun is_pauser(arg0: &Policy, arg1: address) : bool {
        let v0 = PausersKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PausersKey>(&arg0.id, v0)) {
            let v2 = PausersKey{dummy_field: false};
            0x2::vec_set::contains<address>(0x2::dynamic_field::borrow<PausersKey, 0x2::vec_set::VecSet<address>>(&arg0.id, v2), &arg1)
        } else {
            false
        }
    }

    public fun is_seller_allowed(arg0: &Policy, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_sellers, &arg1)
    }

    public fun is_single_coin(arg0: &Policy) : bool {
        let v0 = SingleCoinKey{dummy_field: false};
        0x2::dynamic_field::exists<SingleCoinKey>(&arg0.id, v0)
    }

    public fun long_cap(arg0: &Policy) : u64 {
        let v0 = LongCapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<LongCapKey>(&arg0.id, v0)) {
            let v2 = LongCapKey{dummy_field: false};
            *0x2::dynamic_field::borrow<LongCapKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun long_held(arg0: &Policy) : u64 {
        let v0 = LongHeldKey{dummy_field: false};
        if (0x2::dynamic_field::exists<LongHeldKey>(&arg0.id, v0)) {
            let v2 = LongHeldKey{dummy_field: false};
            *0x2::dynamic_field::borrow<LongHeldKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun max_pausers() : u64 {
        10
    }

    public fun max_seller_uses() : u64 {
        200
    }

    public fun needs_approval(arg0: &Policy, arg1: u64, arg2: &0x2::clock::Clock) : bool {
        if (arg1 > arg0.approval_threshold) {
            true
        } else if (unapproved_recent(arg0, arg2) + arg1 > arg0.approval_threshold) {
            true
        } else {
            recent_count(arg0, arg2) >= 100
        }
    }

    fun new_impl<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Policy {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(arg6 <= 2592000000, 95);
        assert!(arg4 >= 3600000 && arg4 <= 31622400000, 96);
        let v0 = 0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg0);
        let v1 = 0x2::allowance::funder(v0);
        let v2 = 0x2::allowance::spender(v0);
        assert!(v1 == 0x2::tx_context::sender(arg8), 16);
        assert!(0x1::option::is_some<address>(&v2), 18);
        let v3 = 0x1::option::destroy_some<address>(v2);
        0x2::allowance::issue<0x2::balance::Balance<T0>, Policy>(arg0, 0x2::allowance::settings_permit<Policy>(0x1::internal::permit<Policy>()), arg8);
        let v4 = 0x2::vec_set::empty<0x2::object::ID>();
        0x1::vector::reverse<0x2::object::ID>(&mut arg2);
        let v5 = 0;
        while (v5 < 0x1::vector::length<0x2::object::ID>(&arg2)) {
            0x2::vec_set::insert<0x2::object::ID>(&mut v4, 0x1::vector::pop_back<0x2::object::ID>(&mut arg2));
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<0x2::object::ID>(arg2);
        let v6 = Policy{
            id                 : 0x2::object::new(arg8),
            version            : 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::current(),
            owner              : v1,
            agent              : v3,
            allowed_sellers    : v4,
            approval_threshold : arg3,
            recent             : 0x1::vector::empty<Recent>(),
            period_ms          : arg4,
            period_budget      : arg5,
            period_start_ms    : 0x2::clock::timestamp_ms(arg7),
            spent              : 0,
            reserved           : 0,
            revoked            : false,
            delay_ms           : arg6,
            pending_sellers    : 0x2::vec_map::empty<0x2::object::ID, u64>(),
            pending_limits     : 0x1::option::none<PendingLimits>(),
            coins              : 0x2::vec_set::singleton<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T0>()),
            pending_coins      : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            previous_agent     : 0x1::option::none<address>(),
        };
        let v7 = &mut v6;
        bind_allowance(v7, 0x1::type_name::with_defining_ids<T0>(), *0x2::allowance::name(0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg0)));
        let v8 = PolicyCreated{
            policy_id : 0x2::object::id<Policy>(&v6),
            owner     : v1,
            agent     : v3,
        };
        0x2::event::emit<PolicyCreated>(v8);
        v6
    }

    public fun new_single<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Policy {
        let v0 = new_impl<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        let v1 = SingleCoinKey{dummy_field: false};
        0x2::dynamic_field::add<SingleCoinKey, bool>(&mut v0.id, v1, true);
        v0
    }

    public fun new_v2<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<0x2::object::ID>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::coin_registry::Currency<T0>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Policy {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::coin_registry::decimals<T0>(arg7) == 6, 100);
        new_impl<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg8, arg9)
    }

    public fun owner(arg0: &Policy) : address {
        arg0.owner
    }

    public fun pause(arg0: &mut Policy, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        let v1 = if (v0 == arg0.owner) {
            0
        } else if (is_guardian(arg0, v0)) {
            1
        } else {
            assert!(is_pauser(arg0, v0), 91);
            2
        };
        if (is_paused(arg0)) {
            return
        };
        let v2 = 0x2::clock::timestamp_ms(arg1);
        let v3 = PausedKey{dummy_field: false};
        let v4 = Paused{
            by    : v0,
            at_ms : v2,
        };
        0x2::dynamic_field::add<PausedKey, Paused>(&mut arg0.id, v3, v4);
        let v5 = AgentPaused{
            policy_id : 0x2::object::id<Policy>(arg0),
            by        : v0,
            at_ms     : v2,
            role      : v1,
        };
        0x2::event::emit<AgentPaused>(v5);
    }

    public fun paused(arg0: &Policy) : 0x1::option::Option<Paused> {
        if (is_paused(arg0)) {
            let v1 = PausedKey{dummy_field: false};
            0x1::option::some<Paused>(*0x2::dynamic_field::borrow<PausedKey, Paused>(&arg0.id, v1))
        } else {
            0x1::option::none<Paused>()
        }
    }

    public fun paused_at_ms(arg0: &Paused) : u64 {
        arg0.at_ms
    }

    public fun paused_by(arg0: &Paused) : address {
        arg0.by
    }

    public fun pauser_removal_ready_at(arg0: &Policy, arg1: address) : 0x1::option::Option<u64> {
        let v0 = PendingPauserRemovalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingPauserRemovalsKey>(&arg0.id, v0)) {
            return 0x1::option::none<u64>()
        };
        let v1 = PendingPauserRemovalsKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&arg0.id, v1);
        if (0x2::vec_map::contains<address, u64>(v2, &arg1)) {
            0x1::option::some<u64>(*0x2::vec_map::get<address, u64>(v2, &arg1))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun pausers(arg0: &Policy) : vector<address> {
        let v0 = PausersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PausersKey>(&arg0.id, v0)) {
            return vector[]
        };
        let v1 = PausersKey{dummy_field: false};
        *0x2::vec_set::keys<address>(0x2::dynamic_field::borrow<PausersKey, 0x2::vec_set::VecSet<address>>(&arg0.id, v1))
    }

    public fun pending_approval_threshold(arg0: &PendingLimits) : u64 {
        arg0.approval_threshold
    }

    public fun pending_delay_ms(arg0: &PendingLimits) : u64 {
        arg0.delay_ms
    }

    public fun pending_limits(arg0: &Policy) : 0x1::option::Option<PendingLimits> {
        arg0.pending_limits
    }

    public fun pending_long_cap(arg0: &Policy) : 0x1::option::Option<PendingLongCap> {
        let v0 = PendingLongCapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingLongCapKey>(&arg0.id, v0)) {
            let v2 = PendingLongCapKey{dummy_field: false};
            0x1::option::some<PendingLongCap>(*0x2::dynamic_field::borrow<PendingLongCapKey, PendingLongCap>(&arg0.id, v2))
        } else {
            0x1::option::none<PendingLongCap>()
        }
    }

    public fun pending_long_cap_ready_at_ms(arg0: &PendingLongCap) : u64 {
        arg0.ready_at_ms
    }

    public fun pending_long_cap_value(arg0: &PendingLongCap) : u64 {
        arg0.cap
    }

    public fun pending_pauser_removals(arg0: &Policy) : (vector<address>, vector<u64>) {
        let v0 = PendingPauserRemovalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingPauserRemovalsKey>(&arg0.id, v0)) {
            return (vector[], vector[])
        };
        let v1 = PendingPauserRemovalsKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&arg0.id, v1);
        let v3 = 0x2::vec_map::keys<address, u64>(v2);
        let v4 = &v3;
        let v5 = vector[];
        let v6 = 0;
        while (v6 < 0x1::vector::length<address>(v4)) {
            0x1::vector::push_back<u64>(&mut v5, *0x2::vec_map::get<address, u64>(v2, 0x1::vector::borrow<address>(v4, v6)));
            v6 = v6 + 1;
        };
        (v3, v5)
    }

    public fun pending_period_budget(arg0: &PendingLimits) : u64 {
        arg0.period_budget
    }

    public fun pending_ready_at_ms(arg0: &PendingLimits) : u64 {
        arg0.ready_at_ms
    }

    public fun pending_rule(arg0: &PendingSellerRule) : SellerRule {
        arg0.rule
    }

    public fun pending_rule_clears(arg0: &PendingSellerRule) : bool {
        arg0.clear
    }

    public fun pending_rule_ready_at_ms(arg0: &PendingSellerRule) : u64 {
        arg0.ready_at_ms
    }

    public fun pending_seller_rule(arg0: &Policy, arg1: 0x2::object::ID) : 0x1::option::Option<PendingSellerRule> {
        let v0 = PendingSellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingSellerRulesKey>(&arg0.id, v0)) {
            return 0x1::option::none<PendingSellerRule>()
        };
        let v1 = PendingSellerRulesKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingSellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, PendingSellerRule>>(&arg0.id, v1);
        if (0x2::vec_map::contains<0x2::object::ID, PendingSellerRule>(v2, &arg1)) {
            0x1::option::some<PendingSellerRule>(*0x2::vec_map::get<0x2::object::ID, PendingSellerRule>(v2, &arg1))
        } else {
            0x1::option::none<PendingSellerRule>()
        }
    }

    public fun period_budget(arg0: &Policy) : u64 {
        arg0.period_budget
    }

    public fun propose_remove_pauser(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: address, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        if (!is_pauser(arg0, arg2)) {
            return
        };
        if (arg0.delay_ms == 0) {
            drop_pauser(arg0, arg2);
            return
        };
        let v0 = PendingPauserRemovalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingPauserRemovalsKey>(&arg0.id, v0)) {
            let v1 = PendingPauserRemovalsKey{dummy_field: false};
            0x2::dynamic_field::add<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1, 0x2::vec_map::empty<address, u64>());
        };
        let v2 = 0x2::clock::timestamp_ms(arg3) + arg0.delay_ms;
        let v3 = PendingPauserRemovalsKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<PendingPauserRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v3);
        if (0x2::vec_map::contains<address, u64>(v4, &arg2)) {
            return
        };
        0x2::vec_map::insert<address, u64>(v4, arg2, v2);
        let v5 = PauserRemovalProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            pauser      : arg2,
            ready_at_ms : v2,
        };
        0x2::event::emit<PauserRemovalProposed>(v5);
    }

    fun propose_rule(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: PendingSellerRule, arg3: &0x2::clock::Clock) {
        if (arg0.delay_ms == 0) {
            if (arg2.clear) {
                remove_rule(arg0, arg1);
            } else {
                put_rule(arg0, arg1, arg2.rule);
            };
            return
        };
        arg2.ready_at_ms = 0x2::clock::timestamp_ms(arg3) + arg0.delay_ms;
        let v0 = PendingSellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingSellerRulesKey>(&arg0.id, v0)) {
            let v1 = PendingSellerRulesKey{dummy_field: false};
            0x2::dynamic_field::add<PendingSellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, PendingSellerRule>>(&mut arg0.id, v1, 0x2::vec_map::empty<0x2::object::ID, PendingSellerRule>());
        };
        let v2 = PendingSellerRulesKey{dummy_field: false};
        0x2::vec_map::insert<0x2::object::ID, PendingSellerRule>(0x2::dynamic_field::borrow_mut<PendingSellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, PendingSellerRule>>(&mut arg0.id, v2), arg1, arg2);
        let v3 = SellerRuleProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            seller_id   : arg1,
            cap         : arg2.rule.cap,
            count       : arg2.rule.count,
            window_ms   : arg2.rule.window_ms,
            cleared     : arg2.clear,
            ready_at_ms : arg2.ready_at_ms,
        };
        0x2::event::emit<SellerRuleProposed>(v3);
    }

    fun prune(arg0: &mut Policy, arg1: &0x2::clock::Clock) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Recent>(&arg0.recent)) {
            if (0x1::vector::borrow<Recent>(&arg0.recent, v0).at_ms <= cutoff(arg1)) {
                let v1 = 0x1::vector::swap_remove<Recent>(&mut arg0.recent, v0);
                forget_counted_from(arg0, v1.intent_id);
                continue
            };
            v0 = v0 + 1;
        };
    }

    fun put_held(arg0: &mut Policy, arg1: u64) {
        let v0 = LongHeldKey{dummy_field: false};
        if (0x2::dynamic_field::exists<LongHeldKey>(&arg0.id, v0)) {
            let v1 = LongHeldKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<LongHeldKey, u64>(&mut arg0.id, v1) = arg1;
        } else {
            let v2 = LongHeldKey{dummy_field: false};
            0x2::dynamic_field::add<LongHeldKey, u64>(&mut arg0.id, v2, arg1);
        };
    }

    fun put_rule(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: SellerRule) {
        let v0 = SellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<SellerRulesKey>(&arg0.id, v0)) {
            let v1 = SellerRulesKey{dummy_field: false};
            0x2::dynamic_field::add<SellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, SellerRule>>(&mut arg0.id, v1, 0x2::vec_map::empty<0x2::object::ID, SellerRule>());
        };
        let v2 = SellerRulesKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<SellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, SellerRule>>(&mut arg0.id, v2);
        if (0x2::vec_map::contains<0x2::object::ID, SellerRule>(v3, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, SellerRule>(v3, &arg1);
        };
        0x2::vec_map::insert<0x2::object::ID, SellerRule>(v3, arg1, arg2);
        let v6 = SellerRuleChanged{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
            cap       : arg2.cap,
            count     : arg2.count,
            window_ms : arg2.window_ms,
            cleared   : false,
        };
        0x2::event::emit<SellerRuleChanged>(v6);
    }

    fun put_u64(arg0: &mut Policy, arg1: LongCapKey, arg2: u64) {
        if (0x2::dynamic_field::exists<LongCapKey>(&arg0.id, arg1)) {
            *0x2::dynamic_field::borrow_mut<LongCapKey, u64>(&mut arg0.id, arg1) = arg2;
        } else {
            0x2::dynamic_field::add<LongCapKey, u64>(&mut arg0.id, arg1, arg2);
        };
    }

    public fun recent_count(arg0: &Policy, arg1: &0x2::clock::Clock) : u64 {
        let v0 = 0;
        let v1 = &arg0.recent;
        let v2 = 0;
        while (v2 < 0x1::vector::length<Recent>(v1)) {
            if (0x1::vector::borrow<Recent>(v1, v2).at_ms > cutoff(arg1)) {
                v0 = v0 + 1;
            };
            v2 = v2 + 1;
        };
        v0
    }

    public(friend) fun record_unapproved(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        prune(arg0, arg4);
        assert!(unapproved_recent(arg0, arg4) + arg3 <= arg0.approval_threshold, 12);
        let v0 = &arg0.recent;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Recent>(v0)) {
            if (0x1::vector::borrow<Recent>(v0, v1).intent_id == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 8 */
                if (0x1::option::is_some<u64>(&v2)) {
                    let v3 = 0x1::vector::borrow_mut<Recent>(&mut arg0.recent, 0x1::option::destroy_some<u64>(v2));
                    v3.amount = v3.amount + arg3;
                    v3.at_ms = 0x2::clock::timestamp_ms(arg4);
                } else {
                    assert!(0x1::vector::length<Recent>(&arg0.recent) < 100, 12);
                    let v4 = Recent{
                        intent_id : arg1,
                        at_ms     : 0x2::clock::timestamp_ms(arg4),
                        amount    : arg3,
                    };
                    0x1::vector::push_back<Recent>(&mut arg0.recent, v4);
                    forget_counted_from(arg0, arg1);
                    let v5 = CountedFrom{intent_id: arg1};
                    0x2::dynamic_field::add<CountedFrom, u64>(&mut arg0.id, v5, arg2);
                };
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 8 */
    }

    public(friend) fun release_seller(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u64) {
        if (arg4 == 0) {
            return
        };
        let v0 = SellerUsageKey{seller_id: arg1};
        if (!0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v0)) {
            return
        };
        let v1 = 0x2::dynamic_field::borrow_mut<SellerUsageKey, vector<SellerUse>>(&mut arg0.id, v0);
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<SellerUse>(v1)) {
            let v4 = 0x1::vector::borrow<SellerUse>(v1, v2);
            if (v4.intent_id == arg2 && v4.index == arg3) {
                v3 = 0x1::option::some<u64>(v2);
                /* label 14 */
                if (0x1::option::is_none<u64>(&v3)) {
                    return
                };
                let v5 = 0x1::vector::borrow_mut<SellerUse>(v1, 0x1::option::destroy_some<u64>(v3));
                let v6 = if (v5.amount > arg4) {
                    v5.amount - arg4
                } else {
                    0
                };
                v5.amount = v6;
                return
            };
            v2 = v2 + 1;
        };
        v3 = 0x1::option::none<u64>();
        /* goto 14 */
    }

    public(friend) fun release_unapproved(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        prune(arg0, arg4);
        if (arg3 == 0) {
            return
        };
        let v0 = &arg0.recent;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Recent>(v0)) {
            if (0x1::vector::borrow<Recent>(v0, v1).intent_id == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 9 */
                if (0x1::option::is_none<u64>(&v2)) {
                    return
                };
                let v3 = CountedFrom{intent_id: arg1};
                if (0x2::dynamic_field::exists_<CountedFrom>(&arg0.id, v3) && arg2 < *0x2::dynamic_field::borrow<CountedFrom, u64>(&arg0.id, v3)) {
                    return
                };
                let v4 = 0x1::option::destroy_some<u64>(v2);
                let v5 = 0x1::vector::borrow_mut<Recent>(&mut arg0.recent, v4);
                let v6 = if (v5.amount > arg3) {
                    v5.amount - arg3
                } else {
                    0
                };
                v5.amount = v6;
                if (v5.amount == 0) {
                    0x1::vector::swap_remove<Recent>(&mut arg0.recent, v4);
                    forget_counted_from(arg0, arg1);
                };
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 9 */
    }

    public fun remove_coin<T0>(arg0: &mut Policy, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 16);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.pending_coins, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(&mut arg0.pending_coins, &v0);
        };
        if (0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.coins, &v0)) {
            0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.coins, &v0);
        };
        let v3 = CoinAllowed{
            policy_id : 0x2::object::id<Policy>(arg0),
            coin      : v0,
            allowed   : false,
        };
        0x2::event::emit<CoinAllowed>(v3);
    }

    public fun remove_guardian(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: address, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        if (!is_guardian(arg0, arg2)) {
            return
        };
        if (arg0.delay_ms == 0) {
            drop_guardian(arg0, arg2);
            return
        };
        let v0 = PendingGuardianRemovalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingGuardianRemovalsKey>(&arg0.id, v0)) {
            let v1 = PendingGuardianRemovalsKey{dummy_field: false};
            0x2::dynamic_field::add<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v1, 0x2::vec_map::empty<address, u64>());
        };
        let v2 = 0x2::clock::timestamp_ms(arg3) + arg0.delay_ms;
        let v3 = PendingGuardianRemovalsKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<PendingGuardianRemovalsKey, 0x2::vec_map::VecMap<address, u64>>(&mut arg0.id, v3);
        if (0x2::vec_map::contains<address, u64>(v4, &arg2)) {
            return
        };
        0x2::vec_map::insert<address, u64>(v4, arg2, v2);
        let v5 = GuardianRemovalProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            guardian    : arg2,
            ready_at_ms : v2,
        };
        0x2::event::emit<GuardianRemovalProposed>(v5);
    }

    fun remove_rule(arg0: &mut Policy, arg1: 0x2::object::ID) {
        let v0 = SellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<SellerRulesKey>(&arg0.id, v0)) {
            return
        };
        let v1 = SellerRulesKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow_mut<SellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, SellerRule>>(&mut arg0.id, v1);
        if (!0x2::vec_map::contains<0x2::object::ID, SellerRule>(v2, &arg1)) {
            return
        };
        let (_, v4) = 0x2::vec_map::remove<0x2::object::ID, SellerRule>(v2, &arg1);
        let v5 = v4;
        let v6 = SellerUsageKey{seller_id: arg1};
        if (0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v6)) {
            0x2::dynamic_field::remove<SellerUsageKey, vector<SellerUse>>(&mut arg0.id, v6);
        };
        let v7 = SellerRuleChanged{
            policy_id : 0x2::object::id<Policy>(arg0),
            seller_id : arg1,
            cap       : v5.cap,
            count     : v5.count,
            window_ms : v5.window_ms,
            cleared   : true,
        };
        0x2::event::emit<SellerRuleChanged>(v7);
    }

    public(friend) fun repair_count(arg0: &mut TallyRepair, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u64) {
        assert!(arg2 == arg0.policy_id, 103);
        let v0 = 0x2::address::to_u256(0x2::object::id_to_address(&arg1));
        assert!(0x1::option::is_none<u256>(&arg0.last) || v0 > *0x1::option::borrow<u256>(&arg0.last), 104);
        arg0.last = 0x1::option::some<u256>(v0);
        arg0.reserved = arg0.reserved + arg3;
        arg0.long_held = arg0.long_held + arg4;
    }

    public(friend) fun reserve(arg0: &mut Policy, arg1: u64, arg2: &0x2::clock::Clock) {
        roll(arg0, arg2);
        assert!(arg0.spent + arg0.reserved + arg1 <= arg0.period_budget, 13);
        arg0.reserved = arg0.reserved + arg1;
    }

    public(friend) fun reserve_long(arg0: &mut Policy, arg1: u64) {
        let v0 = long_held(arg0) + arg1;
        assert!(v0 <= long_cap(arg0), 80);
        put_held(arg0, v0);
    }

    public fun reserved(arg0: &Policy) : u64 {
        arg0.reserved
    }

    public fun resume(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 16);
        if (!is_paused(arg0)) {
            return
        };
        let v0 = PausedKey{dummy_field: false};
        0x2::dynamic_field::remove<PausedKey, Paused>(&mut arg0.id, v0);
        let v1 = AgentResumed{
            policy_id : 0x2::object::id<Policy>(arg0),
            by        : 0x2::tx_context::sender(arg3),
            at_ms     : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<AgentResumed>(v1);
    }

    public fun revoke(arg0: &mut Policy, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 16);
        arg0.revoked = true;
        let v0 = PolicyRevoked{policy_id: 0x2::object::id<Policy>(arg0)};
        0x2::event::emit<PolicyRevoked>(v0);
    }

    public fun revoked(arg0: &Policy) : bool {
        arg0.revoked
    }

    public fun role_contact() : u8 {
        1
    }

    public fun role_owner() : u8 {
        0
    }

    public fun role_pauser() : u8 {
        2
    }

    fun roll(arg0: &mut Policy, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        if (v0 >= arg0.period_start_ms + arg0.period_ms) {
            arg0.period_start_ms = v0;
            arg0.spent = 0;
        };
    }

    public fun rotate_agent<T0>(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg3: address, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        let v0 = 0x2::allowance::allowance_settings<0x2::balance::Balance<T0>>(arg2);
        assert!(0x2::allowance::funder(v0) == arg0.owner, 17);
        let v1 = 0x2::allowance::app(v0);
        let v2 = 0x1::type_name::with_defining_ids<Policy>();
        assert!(0x1::option::contains<0x1::type_name::TypeName>(&v1, &v2), 17);
        assert_coin<T0>(arg0);
        assert_bound<T0>(arg0, arg2);
        let v3 = 0x2::allowance::spender(v0);
        let v4 = if (arg0.agent == arg3) {
            if (0x1::option::is_some<address>(&arg0.previous_agent)) {
                v3 == arg0.previous_agent
            } else {
                false
            }
        } else {
            false
        };
        let v5 = if (0x1::option::contains<address>(&v3, &arg0.agent)) {
            true
        } else if (0x1::option::contains<address>(&v3, &arg3)) {
            true
        } else {
            v4
        };
        assert!(v5, 17);
        0x2::allowance::rotate_spender<0x2::balance::Balance<T0>, Policy>(arg2, 0x2::allowance::settings_permit<Policy>(0x1::internal::permit<Policy>()), arg3);
        if (arg0.agent != arg3) {
            arg0.previous_agent = 0x1::option::some<address>(arg0.agent);
            arg0.agent = arg3;
            let v6 = AgentRotated{
                policy_id : 0x2::object::id<Policy>(arg0),
                agent     : arg3,
            };
            0x2::event::emit<AgentRotated>(v6);
        };
    }

    public fun rule_cap(arg0: &SellerRule) : u64 {
        arg0.cap
    }

    public fun rule_count(arg0: &SellerRule) : u64 {
        arg0.count
    }

    public fun rule_window_ms(arg0: &SellerRule) : u64 {
        arg0.window_ms
    }

    public fun seller_ready_at(arg0: &Policy, arg1: 0x2::object::ID) : 0x1::option::Option<u64> {
        if (0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.pending_sellers, &arg1)) {
            0x1::option::some<u64>(*0x2::vec_map::get<0x2::object::ID, u64>(&arg0.pending_sellers, &arg1))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun seller_rule(arg0: &Policy, arg1: 0x2::object::ID) : 0x1::option::Option<SellerRule> {
        let v0 = SellerRulesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<SellerRulesKey>(&arg0.id, v0)) {
            return 0x1::option::none<SellerRule>()
        };
        let v1 = SellerRulesKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<SellerRulesKey, 0x2::vec_map::VecMap<0x2::object::ID, SellerRule>>(&arg0.id, v1);
        if (0x2::vec_map::contains<0x2::object::ID, SellerRule>(v2, &arg1)) {
            0x1::option::some<SellerRule>(*0x2::vec_map::get<0x2::object::ID, SellerRule>(v2, &arg1))
        } else {
            0x1::option::none<SellerRule>()
        }
    }

    public fun seller_use_times(arg0: &Policy, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : vector<u64> {
        let v0 = seller_rule(arg0, arg1);
        let v1 = SellerUsageKey{seller_id: arg1};
        if (0x1::option::is_none<SellerRule>(&v0) || !0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v1)) {
            return vector[]
        };
        let v2 = 0x1::option::destroy_some<SellerRule>(v0);
        let v3 = 0x2::dynamic_field::borrow<SellerUsageKey, vector<SellerUse>>(&arg0.id, v1);
        let v4 = vector[];
        let v5 = 0;
        while (v5 < 0x1::vector::length<SellerUse>(v3)) {
            let v6 = 0x1::vector::borrow<SellerUse>(v3, v5);
            if (v6.at_ms > since(arg2, v2.window_ms)) {
                0x1::vector::push_back<u64>(&mut v4, v6.at_ms);
            };
            v5 = v5 + 1;
        };
        v4
    }

    public fun seller_used(arg0: &Policy, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : (u64, u64) {
        let v0 = seller_rule(arg0, arg1);
        let v1 = SellerUsageKey{seller_id: arg1};
        if (0x1::option::is_none<SellerRule>(&v0) || !0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v1)) {
            return (0, 0)
        };
        let v2 = 0x1::option::destroy_some<SellerRule>(v0);
        let v3 = 0x2::dynamic_field::borrow<SellerUsageKey, vector<SellerUse>>(&arg0.id, v1);
        let v4 = 0;
        let v5 = 0;
        let v6 = 0;
        while (v6 < 0x1::vector::length<SellerUse>(v3)) {
            let v7 = 0x1::vector::borrow<SellerUse>(v3, v6);
            if (v7.at_ms > since(arg2, v2.window_ms)) {
                v5 = v5 + v7.amount;
                v4 = v4 + 1;
            };
            v6 = v6 + 1;
        };
        (v5, v4)
    }

    public fun seller_uses_kept(arg0: &Policy, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : u64 {
        let v0 = SellerUsageKey{seller_id: arg1};
        let v1 = seller_rule(arg0, arg1);
        if (0x1::option::is_none<SellerRule>(&v1) || !0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v0)) {
            return 0
        };
        let v2 = 0x2::dynamic_field::borrow<SellerUsageKey, vector<SellerUse>>(&arg0.id, v0);
        let v3 = 0;
        let v4 = 0;
        while (v4 < 0x1::vector::length<SellerUse>(v2)) {
            if (0x1::vector::borrow<SellerUse>(v2, v4).at_ms > since(arg2, 2592000000)) {
                v3 = v3 + 1;
            };
            v4 = v4 + 1;
        };
        v3
    }

    public fun set_limits(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg6) == arg0.owner, 16);
        assert!(arg4 <= 2592000000, 95);
        let v0 = if (arg2 > arg0.approval_threshold) {
            true
        } else if (arg3 > arg0.period_budget) {
            true
        } else {
            arg4 < arg0.delay_ms
        };
        let v1 = arg0.delay_ms;
        if (arg2 < arg0.approval_threshold) {
            arg0.approval_threshold = arg2;
        };
        if (arg3 < arg0.period_budget) {
            arg0.period_budget = arg3;
        };
        if (arg4 > arg0.delay_ms) {
            arg0.delay_ms = arg4;
        };
        arg0.pending_limits = 0x1::option::none<PendingLimits>();
        if (v0 && v1 > 0) {
            let v2 = 0x2::clock::timestamp_ms(arg5) + v1;
            let v3 = PendingLimits{
                approval_threshold : arg2,
                period_budget      : arg3,
                delay_ms           : arg4,
                ready_at_ms        : v2,
            };
            arg0.pending_limits = 0x1::option::some<PendingLimits>(v3);
            let v4 = LimitsProposed{
                policy_id          : 0x2::object::id<Policy>(arg0),
                approval_threshold : arg2,
                period_budget      : arg3,
                delay_ms           : arg4,
                ready_at_ms        : v2,
            };
            0x2::event::emit<LimitsProposed>(v4);
        } else if (v0) {
            arg0.approval_threshold = arg2;
            arg0.period_budget = arg3;
            arg0.delay_ms = arg4;
        };
        emit_limits(arg0);
    }

    public fun set_long_cap(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 16);
        drop_pending_long_cap(arg0);
        if (arg2 <= long_cap(arg0) || arg0.delay_ms == 0) {
            let v0 = LongCapKey{dummy_field: false};
            put_u64(arg0, v0, arg2);
            let v1 = LongCapChanged{
                policy_id : 0x2::object::id<Policy>(arg0),
                cap       : arg2,
            };
            0x2::event::emit<LongCapChanged>(v1);
            return
        };
        let v2 = 0x2::clock::timestamp_ms(arg3) + arg0.delay_ms;
        let v3 = PendingLongCapKey{dummy_field: false};
        let v4 = PendingLongCap{
            cap         : arg2,
            ready_at_ms : v2,
        };
        0x2::dynamic_field::add<PendingLongCapKey, PendingLongCap>(&mut arg0.id, v3, v4);
        let v5 = LongCapProposed{
            policy_id   : 0x2::object::id<Policy>(arg0),
            cap         : arg2,
            ready_at_ms : v2,
        };
        0x2::event::emit<LongCapProposed>(v5);
    }

    public fun set_seller_rule(arg0: &mut Policy, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg7) == arg0.owner, 16);
        assert!(arg3 > 0 || arg4 > 0, 69);
        let v0 = if (arg5 == 86400000) {
            true
        } else if (arg5 == 604800000) {
            true
        } else {
            arg5 == 2592000000
        };
        assert!(v0, 69);
        assert!(arg4 <= 100, 69);
        let v1 = SellerRule{
            cap       : arg3,
            count     : arg4,
            window_ms : arg5,
        };
        drop_pending_rule(arg0, arg2);
        let v2 = seller_rule(arg0, arg2);
        if (0x1::option::is_none<SellerRule>(&v2)) {
            put_rule(arg0, arg2, v1);
            return
        };
        let v3 = 0x1::option::destroy_some<SellerRule>(v2);
        let v4 = if (arg5 > v3.window_ms) {
            arg5
        } else {
            v3.window_ms
        };
        let v5 = SellerRule{
            cap       : tighter(v3.cap, arg3),
            count     : tighter(v3.count, arg4),
            window_ms : v4,
        };
        put_rule(arg0, arg2, v5);
        if (v5 != v1) {
            let v6 = PendingSellerRule{
                rule        : v1,
                clear       : false,
                ready_at_ms : 0,
            };
            propose_rule(arg0, arg2, v6, arg6);
        };
    }

    public(friend) fun settle(arg0: &mut Policy, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        roll(arg0, arg3);
        let v0 = arg1 + arg2;
        let v1 = if (arg0.reserved > v0) {
            arg0.reserved - v0
        } else {
            0
        };
        arg0.reserved = v1;
        arg0.spent = arg0.spent + arg2;
    }

    public(friend) fun settle_long(arg0: &mut Policy, arg1: u64) {
        let v0 = long_held(arg0);
        let v1 = if (v0 > arg1) {
            v0 - arg1
        } else {
            0
        };
        put_held(arg0, v1);
    }

    public fun share(arg0: Policy) {
        0x2::transfer::share_object<Policy>(arg0);
    }

    fun since(arg0: &0x2::clock::Clock, arg1: u64) : u64 {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        if (v0 > arg1) {
            v0 - arg1
        } else {
            0
        }
    }

    public fun spent(arg0: &Policy) : u64 {
        arg0.spent
    }

    fun tighter(arg0: u64, arg1: u64) : u64 {
        if (arg0 == 0) {
            arg1
        } else if (arg1 == 0) {
            arg0
        } else if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun unapproved_recent(arg0: &Policy, arg1: &0x2::clock::Clock) : u64 {
        let v0 = 0;
        let v1 = &arg0.recent;
        let v2 = 0;
        while (v2 < 0x1::vector::length<Recent>(v1)) {
            let v3 = 0x1::vector::borrow<Recent>(v1, v2);
            if (v3.at_ms > cutoff(arg1)) {
                v0 = v0 + v3.amount;
            };
            v2 = v2 + 1;
        };
        v0
    }

    public(friend) fun use_seller(arg0: &mut Policy, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = seller_rule(arg0, arg1);
        if (0x1::option::is_none<SellerRule>(&v0)) {
            return
        };
        let v1 = 0x1::option::destroy_some<SellerRule>(v0);
        let v2 = SellerUsageKey{seller_id: arg1};
        if (!0x2::dynamic_field::exists<SellerUsageKey>(&arg0.id, v2)) {
            0x2::dynamic_field::add<SellerUsageKey, vector<SellerUse>>(&mut arg0.id, v2, 0x1::vector::empty<SellerUse>());
        };
        let v3 = 0x2::dynamic_field::borrow_mut<SellerUsageKey, vector<SellerUse>>(&mut arg0.id, v2);
        let v4 = 0;
        while (v4 < 0x1::vector::length<SellerUse>(v3)) {
            if (0x1::vector::borrow<SellerUse>(v3, v4).at_ms <= since(arg5, 2592000000)) {
                0x1::vector::swap_remove<SellerUse>(v3, v4);
                continue
            };
            v4 = v4 + 1;
        };
        let v5 = 0;
        let v6 = 0;
        let v7 = 0;
        while (v7 < 0x1::vector::length<SellerUse>(v3)) {
            let v8 = 0x1::vector::borrow<SellerUse>(v3, v7);
            if (v8.at_ms > since(arg5, v1.window_ms)) {
                v6 = v6 + v8.amount;
                v5 = v5 + 1;
            };
            v7 = v7 + 1;
        };
        assert!(v1.count == 0 || v5 < v1.count, 68);
        assert!(v1.cap == 0 || v6 + arg4 <= v1.cap, 67);
        assert!(0x1::vector::length<SellerUse>(v3) < 200, 70);
        let v9 = SellerUse{
            intent_id : arg2,
            index     : arg3,
            at_ms     : 0x2::clock::timestamp_ms(arg5),
            amount    : arg4,
        };
        0x1::vector::push_back<SellerUse>(v3, v9);
    }

    // decompiled from Move bytecode v7
}

