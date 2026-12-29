module 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet {
    struct SpendingLimits has store {
        daily_limit: u64,
        weekly_limit: u64,
        monthly_limit: u64,
        daily_spent: u64,
        weekly_spent: u64,
        monthly_spent: u64,
        daily_reset_at: u64,
        weekly_reset_at: u64,
        monthly_reset_at: u64,
    }

    struct ReversalWindow has store {
        payment_id: 0x2::object::ID,
        amount: u64,
        expires_at_ms: u64,
    }

    struct MultiSigConfig has store {
        threshold_amount: u64,
        required_approvals: u64,
        collected_approvals: 0x2::table::Table<address, bool>,
        approval_expires_at: u64,
        pending_amount: u64,
    }

    struct AgentWallet has key {
        id: 0x2::object::UID,
        owner: address,
        agent_name: 0x1::string::String,
        is_active: bool,
        limits: SpendingLimits,
        whitelist: 0x2::vec_set::VecSet<address>,
        reversal_windows: 0x2::table::Table<0x2::object::ID, ReversalWindow>,
        multi_sig: MultiSigConfig,
        created_at_ms: u64,
        total_spent_lifetime: u64,
        transaction_count: u64,
    }

    struct AgentCap has store, key {
        id: 0x2::object::UID,
        wallet_id: 0x2::object::ID,
    }

    struct AgentWalletCreated has copy, drop {
        wallet_id: 0x2::object::ID,
        owner: address,
        agent_name: 0x1::string::String,
    }

    struct SpendingLimitUpdated has copy, drop {
        wallet_id: 0x2::object::ID,
        daily: u64,
        weekly: u64,
        monthly: u64,
    }

    struct VendorWhitelisted has copy, drop {
        wallet_id: 0x2::object::ID,
        vendor: address,
    }

    struct VendorRemoved has copy, drop {
        wallet_id: 0x2::object::ID,
        vendor: address,
    }

    struct MultiSigConfigured has copy, drop {
        wallet_id: 0x2::object::ID,
        threshold: u64,
        required_approvals: u64,
    }

    struct WalletPaused has copy, drop {
        wallet_id: 0x2::object::ID,
    }

    struct WalletActivated has copy, drop {
        wallet_id: 0x2::object::ID,
    }

    public entry fun activate(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        arg0.is_active = true;
        let v0 = WalletActivated{wallet_id: arg1.wallet_id};
        0x2::event::emit<WalletActivated>(v0);
    }

    public(friend) fun add_reversal_window(arg0: &mut AgentWallet, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        let v0 = ReversalWindow{
            payment_id    : arg1,
            amount        : arg2,
            expires_at_ms : 0x2::clock::timestamp_ms(arg4) + arg3,
        };
        0x2::table::add<0x2::object::ID, ReversalWindow>(&mut arg0.reversal_windows, arg1, v0);
    }

    public fun cap_wallet_id(arg0: &AgentCap) : 0x2::object::ID {
        arg0.wallet_id
    }

    public(friend) fun check_and_consume_payment(arg0: &mut AgentWallet, arg1: address, arg2: u64, arg3: &0x2::clock::Clock) : bool {
        assert!(arg0.is_active, 2);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        if (v0 >= arg0.limits.daily_reset_at) {
            arg0.limits.daily_spent = 0;
            arg0.limits.daily_reset_at = v0 + 86400000;
        };
        if (v0 >= arg0.limits.weekly_reset_at) {
            arg0.limits.weekly_spent = 0;
            arg0.limits.weekly_reset_at = v0 + 604800000;
        };
        if (v0 >= arg0.limits.monthly_reset_at) {
            arg0.limits.monthly_spent = 0;
            arg0.limits.monthly_reset_at = v0 + 2592000000;
        };
        assert!(arg0.limits.daily_spent + arg2 <= arg0.limits.daily_limit, 3);
        assert!(arg0.limits.weekly_spent + arg2 <= arg0.limits.weekly_limit, 3);
        assert!(arg0.limits.monthly_spent + arg2 <= arg0.limits.monthly_limit, 3);
        if (!0x2::vec_set::is_empty<address>(&arg0.whitelist)) {
            assert!(0x2::vec_set::contains<address>(&arg0.whitelist, &arg1), 4);
        };
        arg0.limits.daily_spent = arg0.limits.daily_spent + arg2;
        arg0.limits.weekly_spent = arg0.limits.weekly_spent + arg2;
        arg0.limits.monthly_spent = arg0.limits.monthly_spent + arg2;
        arg0.total_spent_lifetime = arg0.total_spent_lifetime + arg2;
        arg0.transaction_count = arg0.transaction_count + 1;
        arg2 >= arg0.multi_sig.threshold_amount && false || true
    }

    public(friend) fun check_reversal_window(arg0: &AgentWallet, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : (bool, u64) {
        if (0x2::table::contains<0x2::object::ID, ReversalWindow>(&arg0.reversal_windows, arg1)) {
            let v0 = 0x2::table::borrow<0x2::object::ID, ReversalWindow>(&arg0.reversal_windows, arg1);
            if (0x2::clock::timestamp_ms(arg2) <= v0.expires_at_ms) {
                return (true, v0.amount)
            };
        };
        (false, 0)
    }

    public entry fun create(arg0: vector<u8>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x2::clock::timestamp_ms(0x2::clock::borrow());
        let v2 = SpendingLimits{
            daily_limit      : arg1,
            weekly_limit     : arg2,
            monthly_limit    : arg3,
            daily_spent      : 0,
            weekly_spent     : 0,
            monthly_spent    : 0,
            daily_reset_at   : v1 + 86400000,
            weekly_reset_at  : v1 + 604800000,
            monthly_reset_at : v1 + 2592000000,
        };
        let v3 = MultiSigConfig{
            threshold_amount    : arg4,
            required_approvals  : 2,
            collected_approvals : 0x2::table::new<address, bool>(arg5),
            approval_expires_at : 0,
            pending_amount      : 0,
        };
        let v4 = AgentWallet{
            id                   : 0x2::object::new(arg5),
            owner                : v0,
            agent_name           : 0x1::string::utf8(arg0),
            is_active            : true,
            limits               : v2,
            whitelist            : 0x2::vec_set::empty<address>(),
            reversal_windows     : 0x2::table::new<0x2::object::ID, ReversalWindow>(arg5),
            multi_sig            : v3,
            created_at_ms        : v1,
            total_spent_lifetime : 0,
            transaction_count    : 0,
        };
        let v5 = AgentCap{
            id        : 0x2::object::new(arg5),
            wallet_id : 0x2::object::uid_to_inner(&v4.id),
        };
        let v6 = AgentWalletCreated{
            wallet_id  : v5.wallet_id,
            owner      : v0,
            agent_name : v4.agent_name,
        };
        0x2::event::emit<AgentWalletCreated>(v6);
        0x2::transfer::transfer<AgentWallet>(v4, v0);
        0x2::transfer::transfer<AgentCap>(v5, v0);
    }

    public fun get_daily_remaining(arg0: &AgentWallet) : u64 {
        if (arg0.limits.daily_limit > arg0.limits.daily_spent) {
            arg0.limits.daily_limit - arg0.limits.daily_spent
        } else {
            0
        }
    }

    public fun get_multi_sig_threshold(arg0: &AgentWallet) : u64 {
        arg0.multi_sig.threshold_amount
    }

    public fun get_required_approvals(arg0: &AgentWallet) : u64 {
        arg0.multi_sig.required_approvals
    }

    public fun is_active(arg0: &AgentWallet) : bool {
        arg0.is_active
    }

    public fun is_whitelisted(arg0: &AgentWallet, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.whitelist, &arg1)
    }

    public fun owner(arg0: &AgentWallet) : address {
        arg0.owner
    }

    public entry fun pause(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        arg0.is_active = false;
        let v0 = WalletPaused{wallet_id: arg1.wallet_id};
        0x2::event::emit<WalletPaused>(v0);
    }

    public(friend) fun remove_reversal_window(arg0: &mut AgentWallet, arg1: 0x2::object::ID) {
        let ReversalWindow {
            payment_id    : _,
            amount        : _,
            expires_at_ms : _,
        } = 0x2::table::remove<0x2::object::ID, ReversalWindow>(&mut arg0.reversal_windows, arg1);
    }

    public entry fun set_limits(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg5) == arg0.owner, 0);
        arg0.limits.daily_limit = arg2;
        arg0.limits.weekly_limit = arg3;
        arg0.limits.monthly_limit = arg4;
        let v0 = SpendingLimitUpdated{
            wallet_id : arg1.wallet_id,
            daily     : arg2,
            weekly    : arg3,
            monthly   : arg4,
        };
        0x2::event::emit<SpendingLimitUpdated>(v0);
    }

    public entry fun set_multi_sig(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 0);
        assert!(arg2 > 0, 9);
        assert!(arg3 >= 2, 9);
        arg0.multi_sig.threshold_amount = arg2;
        arg0.multi_sig.required_approvals = arg3;
        let v0 = MultiSigConfigured{
            wallet_id          : arg1.wallet_id,
            threshold          : arg2,
            required_approvals : arg3,
        };
        0x2::event::emit<MultiSigConfigured>(v0);
    }

    public fun wallet_id(arg0: &AgentWallet) : 0x2::object::ID {
        0x2::object::id<AgentWallet>(arg0)
    }

    public entry fun whitelist_add(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        assert!(!0x2::vec_set::contains<address>(&arg0.whitelist, &arg2), 1);
        0x2::vec_set::insert<address>(&mut arg0.whitelist, arg2);
        let v0 = VendorWhitelisted{
            wallet_id : arg1.wallet_id,
            vendor    : arg2,
        };
        0x2::event::emit<VendorWhitelisted>(v0);
    }

    public entry fun whitelist_remove(arg0: &mut AgentWallet, arg1: &AgentCap, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.wallet_id == 0x2::object::uid_to_inner(&arg0.id), 0);
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        0x2::vec_set::remove<address>(&mut arg0.whitelist, &arg2);
        let v0 = VendorRemoved{
            wallet_id : arg1.wallet_id,
            vendor    : arg2,
        };
        0x2::event::emit<VendorRemoved>(v0);
    }

    // decompiled from Move bytecode v7
}

