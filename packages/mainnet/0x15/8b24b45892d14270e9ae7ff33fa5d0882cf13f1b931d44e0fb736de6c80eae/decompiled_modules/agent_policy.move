module 0x158b24b45892d14270e9ae7ff33fa5d0882cf13f1b931d44e0fb736de6c80eae::agent_policy {
    struct AgentPolicy has store, key {
        id: 0x2::object::UID,
        agent_pub_key: vector<u8>,
        max_sui_exposure: u64,
        current_exposure: u64,
    }

    struct RiskPolicyCreatedEvent has copy, drop {
        policy_id: address,
        agent_pub_key: vector<u8>,
        max_sui_exposure: u64,
    }

    struct AgentTradeValidatedEvent has copy, drop {
        policy_id: address,
        trade_amount: u64,
        current_exposure: u64,
        max_sui_exposure: u64,
    }

    public fun create_risk_policy(arg0: vector<u8>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : AgentPolicy {
        let v0 = 0x2::object::new(arg2);
        let v1 = RiskPolicyCreatedEvent{
            policy_id        : 0x2::object::uid_to_address(&v0),
            agent_pub_key    : arg0,
            max_sui_exposure : arg1,
        };
        0x2::event::emit<RiskPolicyCreatedEvent>(v1);
        AgentPolicy{
            id               : v0,
            agent_pub_key    : arg0,
            max_sui_exposure : arg1,
            current_exposure : 0,
        }
    }

    public fun validate_agent_trade(arg0: &mut AgentPolicy, arg1: u64) {
        assert!(arg1 > 0, 1);
        assert!((arg0.current_exposure as u128) + (arg1 as u128) <= (arg0.max_sui_exposure as u128), 0);
        arg0.current_exposure = arg0.current_exposure + arg1;
        let v0 = AgentTradeValidatedEvent{
            policy_id        : 0x2::object::uid_to_address(&arg0.id),
            trade_amount     : arg1,
            current_exposure : arg0.current_exposure,
            max_sui_exposure : arg0.max_sui_exposure,
        };
        0x2::event::emit<AgentTradeValidatedEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

