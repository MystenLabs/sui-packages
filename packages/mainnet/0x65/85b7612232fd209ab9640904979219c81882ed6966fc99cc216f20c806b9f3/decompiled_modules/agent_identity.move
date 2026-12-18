module 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::agent_identity {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct AgentRegistry has key {
        id: 0x2::object::UID,
        total_agents: u64,
    }

    struct AgentIdentity has key {
        id: 0x2::object::UID,
        agent_id: u64,
        owner: address,
        agent: address,
        metadata_uri: 0x1::string::String,
        reputation: u64,
        created_ms: u64,
        updated_ms: u64,
        revoked: bool,
    }

    struct AgentRegistered has copy, drop {
        agent_id: u64,
        owner: address,
        agent: address,
        metadata_uri: 0x1::string::String,
        at_ms: u64,
    }

    struct AgentMetadataUpdated has copy, drop {
        agent_id: u64,
        metadata_uri: 0x1::string::String,
        at_ms: u64,
    }

    struct AgentRevoked has copy, drop {
        agent_id: u64,
        owner: address,
        agent: address,
        at_ms: u64,
    }

    struct AgentAction has copy, drop {
        agent_id: u64,
        kind: 0x1::string::String,
        amount: u64,
        recipient: address,
        at_ms: u64,
    }

    struct AgentPenalized has copy, drop {
        agent_id: u64,
        amount: u64,
        reputation_after: u64,
        at_ms: u64,
    }

    public fun agent_id(arg0: &AgentIdentity) : u64 {
        arg0.agent_id
    }

    public fun agent_of(arg0: &AgentIdentity) : address {
        arg0.agent
    }

    public fun assert_active(arg0: &AgentIdentity) {
        assert!(!arg0.revoked, 2);
    }

    public fun created_ms(arg0: &AgentIdentity) : u64 {
        arg0.created_ms
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AgentRegistry{
            id           : 0x2::object::new(arg0),
            total_agents : 0,
        };
        0x2::transfer::share_object<AgentRegistry>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_agent_active(arg0: &AgentIdentity) : bool {
        !arg0.revoked
    }

    public fun is_revoked(arg0: &AgentIdentity) : bool {
        arg0.revoked
    }

    fun is_valid_metadata(arg0: &0x1::string::String) : bool {
        let v0 = 0x1::string::length(arg0);
        v0 > 0 && v0 <= 512
    }

    public fun metadata_uri(arg0: &AgentIdentity) : 0x1::string::String {
        arg0.metadata_uri
    }

    public fun owner_of(arg0: &AgentIdentity) : address {
        arg0.owner
    }

    public fun penalize(arg0: &AdminCap, arg1: &mut AgentIdentity, arg2: u64, arg3: &0x2::clock::Clock) {
        let v0 = if (arg1.reputation >= arg2) {
            arg1.reputation - arg2
        } else {
            0
        };
        arg1.reputation = v0;
        let v1 = AgentPenalized{
            agent_id         : arg1.agent_id,
            amount           : arg2,
            reputation_after : arg1.reputation,
            at_ms            : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<AgentPenalized>(v1);
    }

    public fun record_action(arg0: &mut AgentIdentity, arg1: 0x1::string::String, arg2: u64, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg0.owner || 0x2::tx_context::sender(arg5) == arg0.agent, 7);
        assert_active(arg0);
        arg0.reputation = arg0.reputation + 1;
        let v0 = AgentAction{
            agent_id  : arg0.agent_id,
            kind      : arg1,
            amount    : arg2,
            recipient : arg3,
            at_ms     : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<AgentAction>(v0);
    }

    public fun register_agent(arg0: &mut AgentRegistry, arg1: address, arg2: 0x1::string::String, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg1 != @0x0, 4);
        assert!(is_valid_metadata(&arg2), 3);
        assert!(arg0.total_agents < 18446744073709551615, 6);
        arg0.total_agents = arg0.total_agents + 1;
        let v0 = arg0.total_agents;
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let v2 = AgentIdentity{
            id           : 0x2::object::new(arg4),
            agent_id     : v0,
            owner        : 0x2::tx_context::sender(arg4),
            agent        : arg1,
            metadata_uri : arg2,
            reputation   : 0,
            created_ms   : v1,
            updated_ms   : v1,
            revoked      : false,
        };
        let v3 = AgentRegistered{
            agent_id     : v0,
            owner        : v2.owner,
            agent        : arg1,
            metadata_uri : v2.metadata_uri,
            at_ms        : v1,
        };
        0x2::event::emit<AgentRegistered>(v3);
        0x2::transfer::share_object<AgentIdentity>(v2);
        v0
    }

    public fun reputation(arg0: &AgentIdentity) : u64 {
        arg0.reputation
    }

    public fun revoke_agent(arg0: &AdminCap, arg1: &mut AgentIdentity, arg2: &0x2::clock::Clock) {
        if (arg1.revoked) {
            return
        };
        arg1.revoked = true;
        let v0 = AgentRevoked{
            agent_id : arg1.agent_id,
            owner    : arg1.owner,
            agent    : arg1.agent,
            at_ms    : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<AgentRevoked>(v0);
    }

    public fun revoke_agent_as_owner(arg0: &mut AgentIdentity, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 5);
        if (arg0.revoked) {
            return
        };
        arg0.revoked = true;
        let v0 = AgentRevoked{
            agent_id : arg0.agent_id,
            owner    : arg0.owner,
            agent    : arg0.agent,
            at_ms    : 0x2::clock::timestamp_ms(arg1),
        };
        0x2::event::emit<AgentRevoked>(v0);
    }

    public fun total_agents(arg0: &AgentRegistry) : u64 {
        arg0.total_agents
    }

    public fun update_metadata(arg0: &AdminCap, arg1: &mut AgentIdentity, arg2: 0x1::string::String, arg3: &0x2::clock::Clock) {
        assert!(!arg1.revoked, 2);
        assert!(is_valid_metadata(&arg2), 3);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        arg1.metadata_uri = arg2;
        arg1.updated_ms = v0;
        let v1 = AgentMetadataUpdated{
            agent_id     : arg1.agent_id,
            metadata_uri : arg1.metadata_uri,
            at_ms        : v0,
        };
        0x2::event::emit<AgentMetadataUpdated>(v1);
    }

    public fun updated_ms(arg0: &AgentIdentity) : u64 {
        arg0.updated_ms
    }

    public fun verify_agent(arg0: &AgentIdentity) : bool {
        !arg0.revoked
    }

    // decompiled from Move bytecode v7
}

