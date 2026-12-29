module 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::guardrails {
    struct CategoryRule has drop, store {
        category: 0x1::string::String,
        is_allowed: bool,
        per_payment_max: u64,
        period_limit: u64,
        period_ms: u64,
    }

    struct VelocityRule has store {
        max_transactions: u64,
        period_ms: u64,
        recent_tx_count: u64,
        period_start_ms: u64,
    }

    struct CooldownRule has store {
        threshold_amount: u64,
        cooldown_ms: u64,
        last_large_payment_ms: u64,
    }

    struct GuardrailsConfig has key {
        id: 0x2::object::UID,
        wallet_id: 0x2::object::ID,
        category_rules: 0x2::table::Table<0x1::string::String, CategoryRule>,
        velocity: VelocityRule,
        cooldown: CooldownRule,
        is_enforced: bool,
    }

    struct GuardrailsConfigured has copy, drop {
        wallet_id: 0x2::object::ID,
        max_tx_per_hour: u64,
        cooldown_threshold: u64,
        cooldown_minutes: u64,
    }

    struct CategoryRuleUpdated has copy, drop {
        wallet_id: 0x2::object::ID,
        category: 0x1::string::String,
        is_allowed: bool,
        per_payment_max: u64,
    }

    struct GuardrailViolation has copy, drop {
        wallet_id: 0x2::object::ID,
        violation_type: u8,
        detail: 0x1::string::String,
    }

    public entry fun create_config(arg0: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentWallet, arg1: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentCap, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg1) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::wallet_id(arg0), 4);
        assert!(0x2::tx_context::sender(arg5) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::owner(arg0), 4);
        assert!(arg2 > 0, 6);
        assert!(arg4 > 0, 6);
        let v0 = VelocityRule{
            max_transactions : arg2,
            period_ms        : 3600000,
            recent_tx_count  : 0,
            period_start_ms  : 0,
        };
        let v1 = CooldownRule{
            threshold_amount      : arg3,
            cooldown_ms           : arg4 * 60000,
            last_large_payment_ms : 0,
        };
        let v2 = GuardrailsConfig{
            id             : 0x2::object::new(arg5),
            wallet_id      : 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg1),
            category_rules : 0x2::table::new<0x1::string::String, CategoryRule>(arg5),
            velocity       : v0,
            cooldown       : v1,
            is_enforced    : true,
        };
        let v3 = GuardrailsConfigured{
            wallet_id          : 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg1),
            max_tx_per_hour    : arg2,
            cooldown_threshold : arg3,
            cooldown_minutes   : arg4,
        };
        0x2::event::emit<GuardrailsConfigured>(v3);
        0x2::transfer::transfer<GuardrailsConfig>(v2, 0x2::tx_context::sender(arg5));
    }

    public entry fun remove_category_rule(arg0: &mut GuardrailsConfig, arg1: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentWallet, arg2: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentCap, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        assert!(0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg2) == arg0.wallet_id, 4);
        assert!(0x2::tx_context::sender(arg4) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::owner(arg1), 4);
        let v0 = 0x1::string::utf8(arg3);
        if (0x2::table::contains<0x1::string::String, CategoryRule>(&arg0.category_rules, v0)) {
            0x2::table::remove<0x1::string::String, CategoryRule>(&mut arg0.category_rules, v0);
        };
    }

    public entry fun set_category_rule(arg0: &mut GuardrailsConfig, arg1: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentWallet, arg2: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentCap, arg3: vector<u8>, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::tx_context::TxContext) {
        assert!(0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg2) == arg0.wallet_id, 4);
        assert!(0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg2) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::wallet_id(arg1), 4);
        assert!(0x2::tx_context::sender(arg8) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::owner(arg1), 4);
        let v0 = 0x1::string::utf8(arg3);
        let v1 = CategoryRule{
            category        : v0,
            is_allowed      : arg4,
            per_payment_max : arg5,
            period_limit    : arg6,
            period_ms       : arg7,
        };
        if (0x2::table::contains<0x1::string::String, CategoryRule>(&arg0.category_rules, v0)) {
            *0x2::table::borrow_mut<0x1::string::String, CategoryRule>(&mut arg0.category_rules, v0) = v1;
        } else {
            0x2::table::add<0x1::string::String, CategoryRule>(&mut arg0.category_rules, v0, v1);
        };
        let v2 = CategoryRuleUpdated{
            wallet_id       : arg0.wallet_id,
            category        : v0,
            is_allowed      : arg4,
            per_payment_max : arg5,
        };
        0x2::event::emit<CategoryRuleUpdated>(v2);
    }

    public entry fun toggle_enforcement(arg0: &mut GuardrailsConfig, arg1: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentWallet, arg2: &0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::AgentCap, arg3: &0x2::tx_context::TxContext) {
        assert!(0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::cap_wallet_id(arg2) == arg0.wallet_id, 4);
        assert!(0x2::tx_context::sender(arg3) == 0xd9e641ec7f8bcecb5a13a9aa110b1f5e2a532851491b74624dc81b0abfdcbb0d::agent_wallet::owner(arg1), 4);
        arg0.is_enforced = !arg0.is_enforced;
    }

    public(friend) fun verify_payment(arg0: &mut GuardrailsConfig, arg1: u64, arg2: &0x1::string::String, arg3: &0x2::clock::Clock, arg4: 0x2::object::ID) : bool {
        if (!arg0.is_enforced) {
            return true
        };
        let v0 = *arg2;
        if (0x2::table::contains<0x1::string::String, CategoryRule>(&arg0.category_rules, v0)) {
            let v1 = 0x2::table::borrow<0x1::string::String, CategoryRule>(&arg0.category_rules, v0);
            if (!v1.is_allowed) {
                let v2 = GuardrailViolation{
                    wallet_id      : arg4,
                    violation_type : 1,
                    detail         : v0,
                };
                0x2::event::emit<GuardrailViolation>(v2);
                return false
            };
            if (arg1 > v1.per_payment_max && v1.per_payment_max > 0) {
                let v3 = GuardrailViolation{
                    wallet_id      : arg4,
                    violation_type : 1,
                    detail         : 0x1::string::utf8(b"per-payment max exceeded"),
                };
                0x2::event::emit<GuardrailViolation>(v3);
                return false
            };
        };
        let v4 = 0x2::clock::timestamp_ms(arg3);
        if (arg0.velocity.period_start_ms == 0 || v4 >= arg0.velocity.period_start_ms + arg0.velocity.period_ms) {
            arg0.velocity.recent_tx_count = 1;
            arg0.velocity.period_start_ms = v4;
        } else {
            arg0.velocity.recent_tx_count = arg0.velocity.recent_tx_count + 1;
        };
        if (arg0.velocity.recent_tx_count > arg0.velocity.max_transactions) {
            let v5 = GuardrailViolation{
                wallet_id      : arg4,
                violation_type : 2,
                detail         : 0x1::string::utf8(b"velocity limit exceeded"),
            };
            0x2::event::emit<GuardrailViolation>(v5);
            return false
        };
        if (arg1 >= arg0.cooldown.threshold_amount) {
            if (arg0.cooldown.last_large_payment_ms > 0 && v4 < arg0.cooldown.last_large_payment_ms + arg0.cooldown.cooldown_ms) {
                let v6 = GuardrailViolation{
                    wallet_id      : arg4,
                    violation_type : 3,
                    detail         : 0x1::string::utf8(b"cooldown active"),
                };
                0x2::event::emit<GuardrailViolation>(v6);
                return false
            };
            arg0.cooldown.last_large_payment_ms = v4;
        };
        true
    }

    // decompiled from Move bytecode v7
}

