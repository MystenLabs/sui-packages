module 0x578f539a59cfcf2ff42a79cefcaa81b7440b1ac8f69963a504852b0aa0d92309::citadel {
    struct Vault has store, key {
        id: 0x2::object::UID,
        owner: address,
        paused: bool,
        per_tx_limit: u64,
        daily_limit: u64,
        spent_today: u64,
        day_start: u64,
        nonce_counter: u64,
        balance: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct AgentGrant has drop, store {
        agent: address,
        enabled: bool,
        per_tx_cap: u64,
        daily_cap: u64,
        granted_at: u64,
    }

    struct Proposal has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        recipient: address,
        amount: u64,
        status: u8,
        created_at: u64,
        nonce: u64,
    }

    struct PolicyKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GrantKey has copy, drop, store {
        agent: address,
    }

    struct BindingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GrantState has drop, store {
        revision: u64,
        expires_at: u64,
        period_start: u64,
        spent: u64,
    }

    struct ProposalBinding has drop, store {
        proposer: address,
        grant_revision: u64,
        policy_revision: u64,
        expires_at: u64,
    }

    struct VaultCreated has copy, drop, store {
        vault_id: 0x2::object::ID,
        owner: address,
    }

    struct PolicyUpdated has copy, drop, store {
        vault_id: 0x2::object::ID,
        per_tx_limit: u64,
        daily_limit: u64,
    }

    struct EmergencyPaused has copy, drop, store {
        vault_id: 0x2::object::ID,
    }

    struct EmergencyResumed has copy, drop, store {
        vault_id: 0x2::object::ID,
    }

    struct AgentGranted has copy, drop, store {
        vault_id: 0x2::object::ID,
        agent: address,
        per_tx_cap: u64,
        daily_cap: u64,
    }

    struct AgentRevoked has copy, drop, store {
        vault_id: 0x2::object::ID,
        agent: address,
    }

    struct AgentToggled has copy, drop, store {
        vault_id: 0x2::object::ID,
        agent: address,
        enabled: bool,
    }

    struct ProposalCreated has copy, drop, store {
        vault_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
        recipient: address,
        amount: u64,
        nonce: u64,
    }

    struct ProposalExecuted has copy, drop, store {
        vault_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
        recipient: address,
        amount: u64,
        executed_at: u64,
    }

    struct ProposalCancelled has copy, drop, store {
        vault_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
    }

    struct ProposalBound has copy, drop, store {
        vault_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
        proposer: address,
        grant_revision: u64,
        policy_revision: u64,
        expires_at: u64,
    }

    struct OwnerAuthorized has copy, drop, store {
        vault_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
        owner: address,
        proposer: address,
        grant_revision: u64,
        policy_revision: u64,
        proposer_spent: u64,
    }

    struct FundsDeposited has copy, drop, store {
        vault_id: 0x2::object::ID,
        amount: u64,
    }

    struct FundsWithdrawn has copy, drop, store {
        vault_id: 0x2::object::ID,
        amount: u64,
        recipient: address,
    }

    struct AuditRecorded has copy, drop, store {
        vault_id: 0x2::object::ID,
        recorder: address,
        fingerprint: vector<u8>,
        decision_code: u8,
        recorded_at: u64,
    }

    fun binding(arg0: &Proposal) : &ProposalBinding {
        let v0 = BindingKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<BindingKey>(&arg0.id, v0), 16);
        0x2::dynamic_field::borrow<BindingKey, ProposalBinding>(&arg0.id, v0)
    }

    public fun cancel_proposal(arg0: &mut Vault, arg1: &mut Proposal, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        assert!(arg1.vault == 0x2::object::id<Vault>(arg0), 10);
        assert!(arg1.status == 0, 8);
        arg1.status = 2;
        let v0 = ProposalCancelled{
            vault_id    : 0x2::object::id<Vault>(arg0),
            proposal_id : 0x2::object::id<Proposal>(arg1),
        };
        0x2::event::emit<ProposalCancelled>(v0);
    }

    fun check_agent_limits(arg0: &Vault, arg1: &AgentGrant, arg2: &GrantState, arg3: u64, arg4: u64) : u64 {
        assert!(arg3 <= arg1.per_tx_cap, 7);
        let v0 = if (elapsed(arg0, arg4) || arg2.period_start != arg0.day_start) {
            0
        } else {
            arg2.spent
        };
        assert!(v0 <= arg1.daily_cap && arg3 <= arg1.daily_cap - v0, 11);
        v0
    }

    fun check_vault_limits(arg0: &Vault, arg1: u64, arg2: u64) {
        assert!(arg1 <= arg0.per_tx_limit, 3);
        let v0 = if (elapsed(arg0, arg2)) {
            0
        } else {
            arg0.spent_today
        };
        assert!(v0 <= arg0.daily_limit && arg1 <= arg0.daily_limit - v0, 4);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.balance) >= arg1, 9);
    }

    public fun create_vault(arg0: address, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault{
            id            : 0x2::object::new(arg2),
            owner         : arg0,
            paused        : false,
            per_tx_limit  : 1000000000,
            daily_limit   : 2000000000,
            spent_today   : 0,
            day_start     : 0x2::clock::timestamp_ms(arg1),
            nonce_counter : 0,
            balance       : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        0x2::transfer::share_object<Vault>(v0);
        let v1 = VaultCreated{
            vault_id : 0x2::object::id<Vault>(&v0),
            owner    : arg0,
        };
        0x2::event::emit<VaultCreated>(v1);
    }

    public fun daily_limit(arg0: &Vault) : u64 {
        arg0.daily_limit
    }

    public fun daily_spent(arg0: &Vault) : u64 {
        arg0.spent_today
    }

    public fun deposit(arg0: &mut Vault, arg1: 0x2::coin::Coin<0x2::sui::SUI>) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0, 2);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = FundsDeposited{
            vault_id : 0x2::object::id<Vault>(arg0),
            amount   : v0,
        };
        0x2::event::emit<FundsDeposited>(v1);
    }

    fun elapsed(arg0: &Vault, arg1: u64) : bool {
        assert!(arg1 >= arg0.day_start, 18);
        arg1 - arg0.day_start >= 86400000
    }

    public fun execute_proposal(arg0: &mut Vault, arg1: &mut Proposal, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        assert!(!arg0.paused, 1);
        assert!(arg1.vault == 0x2::object::id<Vault>(arg0), 10);
        assert!(arg1.status == 0, 8);
        assert!(arg1.amount > 0, 2);
        let v0 = binding(arg1);
        let v1 = v0.proposer;
        let v2 = v0.grant_revision;
        let v3 = v0.policy_revision;
        let v4 = 0x2::clock::timestamp_ms(arg2);
        assert!(v4 >= arg1.created_at, 18);
        let (v5, v6) = live_grant(arg0, v1, v4);
        assert!(v6.revision == v2, 13);
        assert!(v4 < v0.expires_at, 14);
        let v7 = check_agent_limits(arg0, v5, v6, arg1.amount, v4);
        pay(arg0, arg1.amount, arg1.recipient, v4, 0x1::option::some<u64>(v3), arg3);
        let v8 = GrantKey{agent: v1};
        let v9 = 0x2::dynamic_field::borrow_mut<GrantKey, GrantState>(&mut arg0.id, v8);
        v9.period_start = arg0.day_start;
        let v10 = v7 + arg1.amount;
        v9.spent = v10;
        arg1.status = 1;
        let v11 = OwnerAuthorized{
            vault_id        : 0x2::object::id<Vault>(arg0),
            proposal_id     : 0x2::object::id<Proposal>(arg1),
            owner           : arg0.owner,
            proposer        : v1,
            grant_revision  : v2,
            policy_revision : v3,
            proposer_spent  : v10,
        };
        0x2::event::emit<OwnerAuthorized>(v11);
        let v12 = ProposalExecuted{
            vault_id    : 0x2::object::id<Vault>(arg0),
            proposal_id : 0x2::object::id<Proposal>(arg1),
            recipient   : arg1.recipient,
            amount      : arg1.amount,
            executed_at : v4,
        };
        0x2::event::emit<ProposalExecuted>(v12);
    }

    public fun grant_agent(arg0: &mut Vault, arg1: address, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 <= 18446744073709551615 - 2592000000, 18);
        grant_agent_until(arg0, arg1, arg2, arg3, v0 + 2592000000, arg4, arg5);
    }

    public fun grant_agent_until(arg0: &mut Vault, arg1: address, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg6) == arg0.owner, 0);
        assert!(arg1 != arg0.owner, 19);
        assert!(!has_agent(arg0, arg1), 20);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        let v1 = if (arg1 != @0x0) {
            if (arg2 > 0) {
                arg3 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 17);
        assert!(arg4 > v0 && arg4 - v0 <= 2592000000, 17);
        let v2 = GrantKey{agent: arg1};
        if (0x2::dynamic_field::exists<GrantKey>(&arg0.id, v2)) {
            let v3 = 0x2::dynamic_field::borrow_mut<GrantKey, GrantState>(&mut arg0.id, v2);
            v3.revision = v3.revision + 1;
            v3.expires_at = arg4;
        } else {
            let v4 = GrantState{
                revision     : 1,
                expires_at   : arg4,
                period_start : arg0.day_start,
                spent        : 0,
            };
            0x2::dynamic_field::add<GrantKey, GrantState>(&mut arg0.id, v2, v4);
        };
        let v5 = AgentGrant{
            agent      : arg1,
            enabled    : true,
            per_tx_cap : arg2,
            daily_cap  : arg3,
            granted_at : v0,
        };
        0x2::dynamic_field::add<address, AgentGrant>(&mut arg0.id, arg1, v5);
        let v6 = AgentGranted{
            vault_id   : 0x2::object::id<Vault>(arg0),
            agent      : arg1,
            per_tx_cap : arg2,
            daily_cap  : arg3,
        };
        0x2::event::emit<AgentGranted>(v6);
    }

    public fun grant_expires_at(arg0: &Vault, arg1: address) : u64 {
        grant_state(arg0, arg1).expires_at
    }

    public fun grant_revision(arg0: &Vault, arg1: address) : u64 {
        grant_state(arg0, arg1).revision
    }

    public fun grant_spent(arg0: &Vault, arg1: address) : u64 {
        let v0 = grant_state(arg0, arg1);
        if (v0.period_start == arg0.day_start) {
            v0.spent
        } else {
            0
        }
    }

    fun grant_state(arg0: &Vault, arg1: address) : &GrantState {
        let v0 = GrantKey{agent: arg1};
        assert!(0x2::dynamic_field::exists<GrantKey>(&arg0.id, v0), 16);
        0x2::dynamic_field::borrow<GrantKey, GrantState>(&arg0.id, v0)
    }

    public fun has_agent(arg0: &Vault, arg1: address) : bool {
        0x2::dynamic_field::exists<address>(&arg0.id, arg1)
    }

    public fun has_binding(arg0: &Proposal) : bool {
        let v0 = BindingKey{dummy_field: false};
        0x2::dynamic_field::exists<BindingKey>(&arg0.id, v0)
    }

    fun invalidate_policy(arg0: &mut Vault) {
        let v0 = PolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PolicyKey>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow_mut<PolicyKey, u64>(&mut arg0.id, v0);
            *v1 = *v1 + 1;
        } else {
            0x2::dynamic_field::add<PolicyKey, u64>(&mut arg0.id, v0, 1);
        };
    }

    public fun is_paused(arg0: &Vault) : bool {
        arg0.paused
    }

    fun live_grant(arg0: &Vault, arg1: address, arg2: u64) : (&AgentGrant, &GrantState) {
        assert!(arg1 != arg0.owner, 19);
        assert!(has_agent(arg0, arg1), 5);
        let v0 = 0x2::dynamic_field::borrow<address, AgentGrant>(&arg0.id, arg1);
        assert!(v0.agent == arg1, 17);
        assert!(v0.enabled, 6);
        let v1 = grant_state(arg0, arg1);
        assert!(arg2 >= v0.granted_at, 18);
        assert!(arg2 < v1.expires_at, 12);
        (v0, v1)
    }

    public fun nonce_counter(arg0: &Vault) : u64 {
        arg0.nonce_counter
    }

    fun pay(arg0: &mut Vault, arg1: u64, arg2: address, arg3: u64, arg4: 0x1::option::Option<u64>, arg5: &mut 0x2::tx_context::TxContext) {
        check_vault_limits(arg0, arg1, arg3);
        if (0x1::option::is_some<u64>(&arg4)) {
            assert!(policy_revision(arg0) == *0x1::option::borrow<u64>(&arg4), 15);
        };
        if (elapsed(arg0, arg3)) {
            arg0.spent_today = 0;
            arg0.day_start = arg3;
        };
        arg0.spent_today = arg0.spent_today + arg1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.balance, arg1), arg5), arg2);
    }

    public fun per_tx_limit(arg0: &Vault) : u64 {
        arg0.per_tx_limit
    }

    public fun policy_revision(arg0: &Vault) : u64 {
        let v0 = PolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PolicyKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<PolicyKey, u64>(&arg0.id, v0)
        } else {
            0
        }
    }

    public fun proposal_amount(arg0: &Proposal) : u64 {
        arg0.amount
    }

    public fun proposal_created_at(arg0: &Proposal) : u64 {
        arg0.created_at
    }

    public fun proposal_expires_at(arg0: &Proposal) : u64 {
        binding(arg0).expires_at
    }

    public fun proposal_grant_revision(arg0: &Proposal) : u64 {
        binding(arg0).grant_revision
    }

    public fun proposal_nonce(arg0: &Proposal) : u64 {
        arg0.nonce
    }

    public fun proposal_policy_revision(arg0: &Proposal) : u64 {
        binding(arg0).policy_revision
    }

    public fun proposal_proposer(arg0: &Proposal) : address {
        binding(arg0).proposer
    }

    public fun proposal_recipient(arg0: &Proposal) : address {
        arg0.recipient
    }

    public fun proposal_status(arg0: &Proposal) : u8 {
        arg0.status
    }

    public fun proposal_vault(arg0: &Proposal) : 0x2::object::ID {
        arg0.vault
    }

    public fun propose(arg0: &mut Vault, arg1: address, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 1);
        assert!(arg2 > 0, 2);
        let v0 = 0x2::tx_context::sender(arg4);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let (v2, v3) = live_grant(arg0, v0, v1);
        check_agent_limits(arg0, v2, v3, arg2, v1);
        check_vault_limits(arg0, arg2, v1);
        let v4 = v3.revision;
        let v5 = policy_revision(arg0);
        let v6 = if (v3.expires_at - v1 <= 900000) {
            v3.expires_at
        } else {
            v1 + 900000
        };
        arg0.nonce_counter = arg0.nonce_counter + 1;
        let v7 = arg0.nonce_counter;
        let v8 = Proposal{
            id         : 0x2::object::new(arg4),
            vault      : 0x2::object::id<Vault>(arg0),
            recipient  : arg1,
            amount     : arg2,
            status     : 0,
            created_at : v1,
            nonce      : v7,
        };
        let v9 = BindingKey{dummy_field: false};
        let v10 = ProposalBinding{
            proposer        : v0,
            grant_revision  : v4,
            policy_revision : v5,
            expires_at      : v6,
        };
        0x2::dynamic_field::add<BindingKey, ProposalBinding>(&mut v8.id, v9, v10);
        let v11 = 0x2::object::id<Proposal>(&v8);
        0x2::transfer::share_object<Proposal>(v8);
        let v12 = ProposalCreated{
            vault_id    : 0x2::object::id<Vault>(arg0),
            proposal_id : v11,
            recipient   : arg1,
            amount      : arg2,
            nonce       : v7,
        };
        0x2::event::emit<ProposalCreated>(v12);
        let v13 = ProposalBound{
            vault_id        : 0x2::object::id<Vault>(arg0),
            proposal_id     : v11,
            proposer        : v0,
            grant_revision  : v4,
            policy_revision : v5,
            expires_at      : v6,
        };
        0x2::event::emit<ProposalBound>(v13);
    }

    public fun record_audit(arg0: &Vault, arg1: vector<u8>, arg2: u8, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        if (v0 != arg0.owner) {
            assert!(!arg0.paused, 1);
            let (_, _) = live_grant(arg0, v0, 0x2::clock::timestamp_ms(arg3));
        };
        let v3 = AuditRecorded{
            vault_id      : 0x2::object::id<Vault>(arg0),
            recorder      : v0,
            fingerprint   : arg1,
            decision_code : arg2,
            recorded_at   : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<AuditRecorded>(v3);
    }

    public fun revoke_agent(arg0: &mut Vault, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        assert!(0x2::dynamic_field::exists<address>(&arg0.id, arg1), 5);
        0x2::dynamic_field::remove<address, AgentGrant>(&mut arg0.id, arg1);
        let v0 = GrantKey{agent: arg1};
        if (0x2::dynamic_field::exists<GrantKey>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow_mut<GrantKey, GrantState>(&mut arg0.id, v0);
            v1.revision = v1.revision + 1;
            v1.expires_at = 0;
        };
        let v2 = AgentRevoked{
            vault_id : 0x2::object::id<Vault>(arg0),
            agent    : arg1,
        };
        0x2::event::emit<AgentRevoked>(v2);
    }

    public fun set_limits(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        if (arg0.per_tx_limit != arg1 || arg0.daily_limit != arg2) {
            invalidate_policy(arg0);
        };
        arg0.per_tx_limit = arg1;
        arg0.daily_limit = arg2;
        let v0 = PolicyUpdated{
            vault_id     : 0x2::object::id<Vault>(arg0),
            per_tx_limit : arg1,
            daily_limit  : arg2,
        };
        0x2::event::emit<PolicyUpdated>(v0);
    }

    public fun set_paused(arg0: &mut Vault, arg1: bool, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        if (arg0.paused != arg1) {
            invalidate_policy(arg0);
        };
        arg0.paused = arg1;
        if (arg1) {
            let v0 = EmergencyPaused{vault_id: 0x2::object::id<Vault>(arg0)};
            0x2::event::emit<EmergencyPaused>(v0);
        } else {
            let v1 = EmergencyResumed{vault_id: 0x2::object::id<Vault>(arg0)};
            0x2::event::emit<EmergencyResumed>(v1);
        };
    }

    public fun toggle_agent(arg0: &mut Vault, arg1: address, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        assert!(0x2::dynamic_field::exists<address>(&arg0.id, arg1), 5);
        let v0 = 0x2::dynamic_field::borrow_mut<address, AgentGrant>(&mut arg0.id, arg1);
        if (v0.enabled != arg2) {
            v0.enabled = arg2;
            let v1 = GrantKey{agent: arg1};
            assert!(0x2::dynamic_field::exists<GrantKey>(&arg0.id, v1), 16);
            let v2 = 0x2::dynamic_field::borrow_mut<GrantKey, GrantState>(&mut arg0.id, v1);
            v2.revision = v2.revision + 1;
        };
        let v3 = AgentToggled{
            vault_id : 0x2::object::id<Vault>(arg0),
            agent    : arg1,
            enabled  : arg2,
        };
        0x2::event::emit<AgentToggled>(v3);
    }

    public fun vault_balance(arg0: &Vault) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.balance)
    }

    public fun vault_owner(arg0: &Vault) : address {
        arg0.owner
    }

    public fun withdraw(arg0: &mut Vault, arg1: u64, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 0);
        assert!(!arg0.paused, 1);
        assert!(arg1 > 0, 2);
        pay(arg0, arg1, arg2, 0x2::clock::timestamp_ms(arg3), 0x1::option::none<u64>(), arg4);
        let v0 = FundsWithdrawn{
            vault_id  : 0x2::object::id<Vault>(arg0),
            amount    : arg1,
            recipient : arg2,
        };
        0x2::event::emit<FundsWithdrawn>(v0);
    }

    // decompiled from Move bytecode v7
}

