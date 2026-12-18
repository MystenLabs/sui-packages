module 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::spending_policy {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct SpendEntry has drop, store {
        at_ms: u64,
        amount: u64,
    }

    struct SpendingPolicy<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        agent: address,
        agent_identity_id: u64,
        identity_bound: bool,
        max_per_tx: u64,
        max_daily: u64,
        total_spent: u128,
        window_start_ms: u64,
        window_spent: u64,
        recent_spends: vector<SpendEntry>,
        allowed_recipients: vector<address>,
        whitelist_required: bool,
        paused: bool,
        paused_by_admin: bool,
        revoked: bool,
        nonce: u64,
    }

    struct ApprovalProof has key {
        id: 0x2::object::UID,
        policy_id: 0x2::object::ID,
        policy_nonce: u64,
        agent_id: u64,
        agent: address,
        amount: u64,
        recipient: address,
        issued_at_ms: u64,
        expires_at_ms: u64,
    }

    struct PolicyCreated has copy, drop {
        policy_id: 0x2::object::ID,
        owner: address,
        agent: address,
        max_per_tx: u64,
        max_daily: u64,
        whitelist_required: bool,
    }

    struct RecipientAdded has copy, drop {
        policy_id: 0x2::object::ID,
        recipient: address,
        allowlist_size: u64,
    }

    struct RecipientRemoved has copy, drop {
        policy_id: 0x2::object::ID,
        recipient: address,
        allowlist_size: u64,
    }

    struct LimitsUpdated has copy, drop {
        policy_id: 0x2::object::ID,
        max_per_tx: u64,
        max_daily: u64,
    }

    struct PolicyRevoked has copy, drop {
        policy_id: 0x2::object::ID,
        agent: address,
    }

    struct PolicyPaused has copy, drop {
        policy_id: 0x2::object::ID,
    }

    struct PolicyUnpaused has copy, drop {
        policy_id: 0x2::object::ID,
    }

    struct IdentityBound has copy, drop {
        policy_id: 0x2::object::ID,
        agent_id: u64,
    }

    struct SpendApproved has copy, drop {
        policy_id: 0x2::object::ID,
        agent: address,
        amount: u64,
        recipient: address,
        window_spent: u64,
        nonce: u64,
    }

    struct ApprovalProofIssued has copy, drop {
        policy_id: 0x2::object::ID,
        proof_id: 0x2::object::ID,
        agent_id: u64,
        amount: u64,
        recipient: address,
        expires_at_ms: u64,
        nonce: u64,
    }

    struct ApprovalProofConsumed has copy, drop {
        policy_id: 0x2::object::ID,
        proof_id: 0x2::object::ID,
        amount: u64,
        recipient: address,
    }

    public fun agent_of<T0>(arg0: &SpendingPolicy<T0>) : address {
        arg0.agent
    }

    public fun owner_of<T0>(arg0: &SpendingPolicy<T0>) : address {
        arg0.owner
    }

    public fun add_recipient<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>, arg2: address) {
        assert!(!arg1.revoked, 6);
        assert!(arg2 != @0x0, 8);
        if (0x1::vector::contains<address>(&arg1.allowed_recipients, &arg2)) {
            return
        };
        assert!(0x1::vector::length<address>(&arg1.allowed_recipients) < 128, 12);
        0x1::vector::push_back<address>(&mut arg1.allowed_recipients, arg2);
        let v0 = RecipientAdded{
            policy_id      : 0x2::object::id<SpendingPolicy<T0>>(arg1),
            recipient      : arg2,
            allowlist_size : 0x1::vector::length<address>(&arg1.allowed_recipients),
        };
        0x2::event::emit<RecipientAdded>(v0);
    }

    public fun agent_identity_id<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.agent_identity_id
    }

    fun assert_identity_binding<T0>(arg0: &SpendingPolicy<T0>, arg1: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity) {
        assert!(arg0.identity_bound, 13);
        assert!(0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_id(arg1) == arg0.agent_identity_id, 11);
        assert!(0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_of(arg1) == arg0.agent, 11);
        0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::assert_active(arg1);
    }

    public fun bind_identity<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>, arg2: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity, arg3: &0x2::tx_context::TxContext) {
        assert!(!arg1.revoked, 6);
        assert!(0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::owner_of(arg2) == arg1.owner, 17);
        assert!(!arg1.identity_bound || arg1.agent_identity_id == 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_id(arg2), 18);
        assert!(0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_of(arg2) == arg1.agent, 11);
        0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::assert_active(arg2);
        arg1.agent_identity_id = 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_id(arg2);
        arg1.identity_bound = true;
        let v0 = IdentityBound{
            policy_id : 0x2::object::id<SpendingPolicy<T0>>(arg1),
            agent_id  : arg1.agent_identity_id,
        };
        0x2::event::emit<IdentityBound>(v0);
    }

    public fun check_and_update<T0>(arg0: &mut SpendingPolicy<T0>, arg1: u64, arg2: address, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg4) == arg0.agent, 1);
        assert!(!arg0.identity_bound, 15);
        validate_and_debit<T0>(arg0, arg1, arg2, arg3);
    }

    public fun check_and_update_with_identity<T0>(arg0: &mut SpendingPolicy<T0>, arg1: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity, arg2: u64, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg0.agent, 1);
        assert_identity_binding<T0>(arg0, arg1);
        validate_and_debit<T0>(arg0, arg2, arg3, arg4);
    }

    public fun consume_approval_proof<T0>(arg0: &SpendingPolicy<T0>, arg1: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity, arg2: ApprovalProof, arg3: &0x2::clock::Clock) {
        assert!(arg2.policy_id == 0x2::object::id<SpendingPolicy<T0>>(arg0), 11);
        assert!(!arg0.revoked, 6);
        assert!(!arg0.paused, 5);
        assert!(arg2.agent_id == 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_id(arg1), 11);
        0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::assert_active(arg1);
        assert!(0x2::clock::timestamp_ms(arg3) <= arg2.expires_at_ms, 10);
        if (arg0.whitelist_required) {
            assert!(0x1::vector::contains<address>(&arg0.allowed_recipients, &arg2.recipient), 4);
        };
        let v0 = ApprovalProofConsumed{
            policy_id : arg2.policy_id,
            proof_id  : 0x2::object::id<ApprovalProof>(&arg2),
            amount    : arg2.amount,
            recipient : arg2.recipient,
        };
        0x2::event::emit<ApprovalProofConsumed>(v0);
        let ApprovalProof {
            id            : v1,
            policy_id     : _,
            policy_nonce  : _,
            agent_id      : _,
            agent         : _,
            amount        : _,
            recipient     : _,
            issued_at_ms  : _,
            expires_at_ms : _,
        } = arg2;
        0x2::object::delete(v1);
    }

    public fun create_policy<T0>(arg0: &AdminCap, arg1: address, arg2: u64, arg3: u64, arg4: bool, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 8);
        assert!(arg2 > 0, 2);
        assert!(arg2 <= arg3, 3);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        let v1 = if (v0 > 86400000) {
            v0 - 86400000
        } else {
            0
        };
        let v2 = SpendingPolicy<T0>{
            id                 : 0x2::object::new(arg6),
            owner              : 0x2::tx_context::sender(arg6),
            agent              : arg1,
            agent_identity_id  : 0,
            identity_bound     : false,
            max_per_tx         : arg2,
            max_daily          : arg3,
            total_spent        : 0,
            window_start_ms    : v1,
            window_spent       : 0,
            recent_spends      : 0x1::vector::empty<SpendEntry>(),
            allowed_recipients : vector[],
            whitelist_required : arg4,
            paused             : false,
            paused_by_admin    : false,
            revoked            : false,
            nonce              : 0,
        };
        let v3 = PolicyCreated{
            policy_id          : 0x2::object::id<SpendingPolicy<T0>>(&v2),
            owner              : v2.owner,
            agent              : arg1,
            max_per_tx         : arg2,
            max_daily          : arg3,
            whitelist_required : arg4,
        };
        0x2::event::emit<PolicyCreated>(v3);
        0x2::transfer::share_object<SpendingPolicy<T0>>(v2);
    }

    public fun generate_approval_proof<T0>(arg0: &mut SpendingPolicy<T0>, arg1: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity, arg2: u64, arg3: address, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : ApprovalProof {
        assert!(0x2::tx_context::sender(arg6) == arg0.agent, 1);
        assert!(arg4 > 0 && arg4 <= 300000, 14);
        assert_identity_binding<T0>(arg0, arg1);
        validate_and_debit<T0>(arg0, arg2, arg3, arg5);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        arg0.nonce = arg0.nonce + 1;
        let v1 = ApprovalProof{
            id            : 0x2::object::new(arg6),
            policy_id     : 0x2::object::id<SpendingPolicy<T0>>(arg0),
            policy_nonce  : arg0.nonce,
            agent_id      : arg0.agent_identity_id,
            agent         : 0x2::tx_context::sender(arg6),
            amount        : arg2,
            recipient     : arg3,
            issued_at_ms  : v0,
            expires_at_ms : v0 + arg4,
        };
        let v2 = ApprovalProofIssued{
            policy_id     : 0x2::object::id<SpendingPolicy<T0>>(arg0),
            proof_id      : 0x2::object::id<ApprovalProof>(&v1),
            agent_id      : arg0.agent_identity_id,
            amount        : arg2,
            recipient     : arg3,
            expires_at_ms : v1.expires_at_ms,
            nonce         : arg0.nonce,
        };
        0x2::event::emit<ApprovalProofIssued>(v2);
        v1
    }

    public fun identity_bound<T0>(arg0: &SpendingPolicy<T0>) : bool {
        arg0.identity_bound
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_paused<T0>(arg0: &SpendingPolicy<T0>) : bool {
        arg0.paused
    }

    public fun is_revoked<T0>(arg0: &SpendingPolicy<T0>) : bool {
        arg0.revoked
    }

    public fun max_daily<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.max_daily
    }

    public fun max_per_tx<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.max_per_tx
    }

    public fun nonce<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.nonce
    }

    fun pause_internal<T0>(arg0: &mut SpendingPolicy<T0>, arg1: bool) {
        assert!(!arg0.revoked, 6);
        arg0.paused = true;
        arg0.paused_by_admin = arg1;
        let v0 = PolicyPaused{policy_id: 0x2::object::id<SpendingPolicy<T0>>(arg0)};
        0x2::event::emit<PolicyPaused>(v0);
    }

    public fun pause_policy<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>) {
        pause_internal<T0>(arg1, true);
    }

    public fun pause_policy_as_owner<T0>(arg0: &mut SpendingPolicy<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 9);
        assert!(!arg0.paused_by_admin, 19);
        pause_internal<T0>(arg0, false);
    }

    public fun proof_agent_id(arg0: &ApprovalProof) : u64 {
        arg0.agent_id
    }

    public fun proof_amount(arg0: &ApprovalProof) : u64 {
        arg0.amount
    }

    public fun proof_expires_at_ms(arg0: &ApprovalProof) : u64 {
        arg0.expires_at_ms
    }

    public fun proof_is_valid<T0>(arg0: &SpendingPolicy<T0>, arg1: &0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::AgentIdentity, arg2: &ApprovalProof, arg3: &0x2::clock::Clock) : bool {
        if (arg2.policy_id == 0x2::object::id<SpendingPolicy<T0>>(arg0)) {
            if (!arg0.revoked) {
                if (!arg0.paused) {
                    if (arg2.agent_id == 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::agent_id(arg1)) {
                        if (0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity::is_agent_active(arg1)) {
                            if (0x2::clock::timestamp_ms(arg3) <= arg2.expires_at_ms) {
                                !arg0.whitelist_required || 0x1::vector::contains<address>(&arg0.allowed_recipients, &arg2.recipient)
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun proof_policy_id(arg0: &ApprovalProof) : 0x2::object::ID {
        arg0.policy_id
    }

    public fun proof_recipient(arg0: &ApprovalProof) : address {
        arg0.recipient
    }

    fun record_spend<T0>(arg0: &mut SpendingPolicy<T0>, arg1: u64, arg2: u64) {
        let v0 = (arg1 / 1350000 + 1) * 1350000;
        let v1 = 0x1::vector::length<SpendEntry>(&arg0.recent_spends);
        if (v1 > 0 && 0x1::vector::borrow<SpendEntry>(&arg0.recent_spends, v1 - 1).at_ms == v0) {
            0x1::vector::borrow_mut<SpendEntry>(&mut arg0.recent_spends, v1 - 1).amount = 0x1::vector::borrow<SpendEntry>(&arg0.recent_spends, v1 - 1).amount + arg2;
        } else {
            let v2 = SpendEntry{
                at_ms  : v0,
                amount : arg2,
            };
            0x1::vector::push_back<SpendEntry>(&mut arg0.recent_spends, v2);
        };
    }

    public fun remove_recipient<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>, arg2: address) {
        assert!(!arg1.revoked, 6);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg1.allowed_recipients, &arg2);
        if (v0) {
            0x1::vector::swap_remove<address>(&mut arg1.allowed_recipients, v1);
            let v2 = RecipientRemoved{
                policy_id      : 0x2::object::id<SpendingPolicy<T0>>(arg1),
                recipient      : arg2,
                allowlist_size : 0x1::vector::length<address>(&arg1.allowed_recipients),
            };
            0x2::event::emit<RecipientRemoved>(v2);
        };
    }

    public fun revoke<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>) {
        if (arg1.revoked) {
            return
        };
        arg1.revoked = true;
        arg1.max_daily = 0;
        arg1.max_per_tx = 0;
        let v0 = PolicyRevoked{
            policy_id : 0x2::object::id<SpendingPolicy<T0>>(arg1),
            agent     : arg1.agent,
        };
        0x2::event::emit<PolicyRevoked>(v0);
    }

    fun roll_window<T0>(arg0: &mut SpendingPolicy<T0>, arg1: u64) {
        let v0 = 0;
        let v1 = 0;
        while (v0 < 0x1::vector::length<SpendEntry>(&arg0.recent_spends)) {
            let v2 = 0x1::vector::borrow<SpendEntry>(&arg0.recent_spends, v0).at_ms;
            if (v2 > arg1 || arg1 - v2 < 86400000) {
                v1 = v1 + 0x1::vector::borrow<SpendEntry>(&arg0.recent_spends, v0).amount;
                v0 = v0 + 1;
                continue
            };
            0x1::vector::remove<SpendEntry>(&mut arg0.recent_spends, v0);
        };
        arg0.window_spent = v1;
        let v3 = if (arg1 > 86400000) {
            arg1 - 86400000
        } else {
            0
        };
        arg0.window_start_ms = v3;
    }

    public fun set_limits<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>, arg2: u64, arg3: u64) {
        assert!(!arg1.revoked, 6);
        assert!(arg2 > 0, 2);
        assert!(arg2 <= arg3, 3);
        arg1.max_per_tx = arg2;
        arg1.max_daily = arg3;
        let v0 = LimitsUpdated{
            policy_id  : 0x2::object::id<SpendingPolicy<T0>>(arg1),
            max_per_tx : arg2,
            max_daily  : arg3,
        };
        0x2::event::emit<LimitsUpdated>(v0);
    }

    public fun total_spent<T0>(arg0: &SpendingPolicy<T0>) : u128 {
        arg0.total_spent
    }

    public fun unpause_policy<T0>(arg0: &AdminCap, arg1: &mut SpendingPolicy<T0>) {
        assert!(!arg1.revoked, 6);
        arg1.paused = false;
        arg1.paused_by_admin = false;
        let v0 = PolicyUnpaused{policy_id: 0x2::object::id<SpendingPolicy<T0>>(arg1)};
        0x2::event::emit<PolicyUnpaused>(v0);
    }

    public fun unpause_policy_as_owner<T0>(arg0: &mut SpendingPolicy<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 9);
        assert!(!arg0.paused_by_admin, 19);
        assert!(!arg0.revoked, 6);
        arg0.paused = false;
        let v0 = PolicyUnpaused{policy_id: 0x2::object::id<SpendingPolicy<T0>>(arg0)};
        0x2::event::emit<PolicyUnpaused>(v0);
    }

    fun validate_and_debit<T0>(arg0: &mut SpendingPolicy<T0>, arg1: u64, arg2: address, arg3: &0x2::clock::Clock) {
        assert!(!arg0.revoked, 6);
        assert!(!arg0.paused, 5);
        assert!(arg1 > 0, 7);
        assert!(arg2 != @0x0, 8);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        roll_window<T0>(arg0, v0);
        assert!(arg1 <= arg0.max_per_tx, 2);
        assert!(arg0.window_spent <= arg0.max_daily, 3);
        assert!(arg1 <= arg0.max_daily - arg0.window_spent, 3);
        if (arg0.whitelist_required) {
            assert!(0x1::vector::contains<address>(&arg0.allowed_recipients, &arg2), 4);
        };
        record_spend<T0>(arg0, v0, arg1);
        arg0.window_spent = arg0.window_spent + arg1;
        arg0.total_spent = arg0.total_spent + (arg1 as u128);
        let v1 = SpendApproved{
            policy_id    : 0x2::object::id<SpendingPolicy<T0>>(arg0),
            agent        : arg0.agent,
            amount       : arg1,
            recipient    : arg2,
            window_spent : arg0.window_spent,
            nonce        : arg0.nonce,
        };
        0x2::event::emit<SpendApproved>(v1);
    }

    public fun whitelist<T0>(arg0: &SpendingPolicy<T0>) : vector<address> {
        arg0.allowed_recipients
    }

    public fun whitelist_contains<T0>(arg0: &SpendingPolicy<T0>, arg1: &address) : bool {
        0x1::vector::contains<address>(&arg0.allowed_recipients, arg1)
    }

    public fun window_spent<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.window_spent
    }

    public fun window_start_ms<T0>(arg0: &SpendingPolicy<T0>) : u64 {
        arg0.window_start_ms
    }

    // decompiled from Move bytecode v7
}

