module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents {
    struct AgentIndex has key {
        id: 0x2::object::UID,
        agents: 0x2::table::Table<address, Mine>,
    }

    struct Mine has copy, drop, store {
        default: 0x2::object::ID,
        all: vector<0x2::object::ID>,
    }

    struct Agent has key {
        id: 0x2::object::UID,
        account: address,
        name: 0x1::string::String,
        source: u8,
        provider: u64,
        model: 0x1::string::String,
        node: 0x1::option::Option<u64>,
        groups: 0x2::vec_map::VecMap<0x2::object::ID, Seat>,
        created_ms: u64,
        version: 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::Min,
    }

    struct Seat has copy, drop, store {
        secrets: 0x2::vec_set::VecSet<0x1::string::String>,
        unattended: bool,
        daily_limit: u64,
        owner_epoch: u64,
    }

    struct PolicyKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AgentPolicy has copy, drop, store {
        default_level: u8,
        apps: 0x2::vec_map::VecMap<0x1::string::String, u8>,
        agents: 0x2::vec_map::VecMap<address, u8>,
        allow_dev: bool,
        default_agent: 0x1::option::Option<address>,
        askers: u8,
    }

    struct ProposalsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Proposals has copy, drop, store {
        next: u64,
        pending: u64,
    }

    struct ProposalKey has copy, drop, store {
        id: u64,
    }

    struct Proposal has copy, drop, store {
        app: 0x1::string::String,
        action: 0x1::string::String,
        args_digest: vector<u8>,
        sealed_args: vector<u8>,
        agent: address,
        for_account: 0x1::option::Option<address>,
        run: vector<u8>,
        by: address,
        created_ms: u64,
        expires_ms: u64,
    }

    struct ExtKey<phantom T0, T1: copy + drop + store> has copy, drop, store {
        key: T1,
    }

    struct AgentCreated has copy, drop {
        agent_id: 0x2::object::ID,
        account: address,
    }

    struct AgentDefault has copy, drop {
        agent_id: 0x2::object::ID,
        account: address,
    }

    struct AgentRemoved has copy, drop {
        agent_id: 0x2::object::ID,
        account: address,
    }

    struct AgentChosen has copy, drop {
        agent_id: 0x2::object::ID,
        account: address,
        source: u8,
        provider: u64,
        model: 0x1::string::String,
        node: 0x1::option::Option<u64>,
    }

    struct AgentServes has copy, drop {
        agent_id: 0x2::object::ID,
        account: address,
        group_id: 0x2::object::ID,
        on: bool,
        unattended: bool,
    }

    struct AgentPolicySet has copy, drop {
        group_id: 0x2::object::ID,
        default_level: u8,
        allow_dev: bool,
        default_agent: 0x1::option::Option<address>,
        askers: u8,
        by: address,
    }

    struct Proposed has copy, drop {
        group_id: 0x2::object::ID,
        id: u64,
        app: 0x1::string::String,
        action: 0x1::string::String,
        agent: address,
        for_account: 0x1::option::Option<address>,
        by: address,
        expires_ms: u64,
    }

    struct ProposalClosed has copy, drop {
        group_id: 0x2::object::ID,
        id: u64,
        approved: bool,
        lapsed: bool,
        by: address,
    }

    public(friend) entry fun remove(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut AgentIndex, arg2: &mut Agent, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_open(arg2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert!(arg2.account == v0, 9);
        let v1 = 0x2::object::id<Agent>(arg2);
        let v2 = 0x2::table::borrow_mut<address, Mine>(&mut arg1.agents, v0);
        assert!(v2.default != v1 || 0x1::vector::length<0x2::object::ID>(&v2.all) == 1, 25);
        let (_, v4) = 0x1::vector::index_of<0x2::object::ID>(&v2.all, &v1);
        0x1::vector::remove<0x2::object::ID>(&mut v2.all, v4);
        if (0x1::vector::is_empty<0x2::object::ID>(&v2.all)) {
            0x2::table::remove<address, Mine>(&mut arg1.agents, v0);
        };
        close(arg2);
        let v5 = AgentRemoved{
            agent_id : v1,
            account  : v0,
        };
        0x2::event::emit_authenticated<AgentRemoved>(v5);
    }

    public fun node(arg0: &Agent) : 0x1::option::Option<u64> {
        arg0.node
    }

    public fun account(arg0: &Agent) : address {
        arg0.account
    }

    public fun address_of(arg0: &Agent) : address {
        let v0 = 0x2::object::id<Agent>(arg0);
        0x2::object::id_to_address(&v0)
    }

    public fun agent_id(arg0: &AgentIndex, arg1: address) : 0x2::object::ID {
        0x2::table::borrow<address, Mine>(&arg0.agents, arg1).default
    }

    public fun agents_of(arg0: &AgentIndex, arg1: address) : vector<0x2::object::ID> {
        if (0x2::table::contains<address, Mine>(&arg0.agents, arg1)) {
            0x2::table::borrow<address, Mine>(&arg0.agents, arg1).all
        } else {
            0x1::vector::empty<0x2::object::ID>()
        }
    }

    public fun agreed(arg0: &Agent, arg1: 0x2::object::ID) : bool {
        0x2::vec_map::contains<0x2::object::ID, Seat>(&arg0.groups, &arg1)
    }

    public fun ask_admins() : u8 {
        2
    }

    public fun ask_readers() : u8 {
        0
    }

    public fun ask_writers() : u8 {
        1
    }

    public(friend) fun assert_not_removed(arg0: &Agent) {
        assert!(!is_removed(arg0), 30);
    }

    fun assert_open(arg0: &Agent) {
        assert_not_removed(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
    }

    fun assert_serving(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg0, arg1, v0, arg2), 15);
        v0
    }

    public(friend) entry fun choose(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut Agent, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: u8, arg5: u64, arg6: 0x1::string::String, arg7: 0x1::option::Option<u64>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_open(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg8, arg9);
        assert!(arg1.account == v0, 9);
        assert!(arg4 <= 3, 10);
        assert!(0x1::string::length(&arg6) <= 128, 6);
        if (arg4 == 3) {
            assert!(0x1::option::is_some<u64>(&arg7), 10);
            let v1 = *0x1::option::borrow<u64>(&arg7);
            assert!(v1 < 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_count(arg3), 11);
            let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg3, v1);
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_operator(&v2) == v0, 12);
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_kind(&v2) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::kind_intelligence(), 13);
        } else {
            assert!(0x1::option::is_none<u64>(&arg7), 10);
        };
        arg1.source = arg4;
        arg1.provider = arg5;
        arg1.model = arg6;
        arg1.node = arg7;
        let v3 = AgentChosen{
            agent_id : 0x2::object::id<Agent>(arg1),
            account  : v0,
            source   : arg4,
            provider : arg5,
            model    : arg1.model,
            node     : arg7,
        };
        0x2::event::emit<AgentChosen>(v3);
    }

    fun close(arg0: &mut Agent) {
        arg0.source = 0;
        arg0.provider = 0;
        arg0.model = 0x1::string::utf8(b"");
        arg0.node = 0x1::option::none<u64>();
        arg0.groups = 0x2::vec_map::empty<0x2::object::ID, Seat>();
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::close_min(&mut arg0.version);
    }

    public(friend) entry fun close_proposal(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u64, arg4: vector<u8>, arg5: address, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_serving(arg1, arg2, arg6, arg7);
        let v0 = proposal(arg1, arg3);
        assert!(0x2::clock::timestamp_ms(arg6) < v0.expires_ms, 22);
        assert!(v0.args_digest == arg4, 21);
        assert!(0x1::option::is_none<address>(&v0.for_account) || v0.for_account == 0x1::option::some<address>(arg5), 23);
        forget(arg1, arg3);
        let v1 = ProposalClosed{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            id       : arg3,
            approved : true,
            lapsed   : false,
            by       : arg5,
        };
        0x2::event::emit<ProposalClosed>(v1);
    }

    public(friend) entry fun create(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut AgentIndex, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: 0x1::string::String, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg4, arg5);
        assert!(0x1::string::length(&arg3) <= 48, 6);
        assert!(!0x2::table::contains<address, Mine>(&arg1.agents, v0) || 0x1::vector::length<0x2::object::ID>(&0x2::table::borrow<address, Mine>(&arg1.agents, v0).all) < 8, 8);
        let v1 = Agent{
            id         : 0x2::object::new(arg5),
            account    : v0,
            name       : arg3,
            source     : 0,
            provider   : 0,
            model      : 0x1::string::utf8(b""),
            node       : 0x1::option::none<u64>(),
            groups     : 0x2::vec_map::empty<0x2::object::ID, Seat>(),
            created_ms : 0x2::clock::timestamp_ms(arg4),
            version    : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::new_min(),
        };
        let v2 = 0x2::object::id<Agent>(&v1);
        if (0x2::table::contains<address, Mine>(&arg1.agents, v0)) {
            0x1::vector::push_back<0x2::object::ID>(&mut 0x2::table::borrow_mut<address, Mine>(&mut arg1.agents, v0).all, v2);
        } else {
            let v3 = 0x1::vector::empty<0x2::object::ID>();
            0x1::vector::push_back<0x2::object::ID>(&mut v3, v2);
            let v4 = Mine{
                default : v2,
                all     : v3,
            };
            0x2::table::add<address, Mine>(&mut arg1.agents, v0, v4);
        };
        let v5 = AgentCreated{
            agent_id : v2,
            account  : v0,
        };
        0x2::event::emit<AgentCreated>(v5);
        0x2::transfer::share_object<Agent>(v1);
    }

    fun device_key(arg0: &vector<u8>) : bool {
        0x1::vector::length<u8>(arg0) == 33 && (*0x1::vector::borrow<u8>(arg0, 0) == 2 || *0x1::vector::borrow<u8>(arg0, 0) == 3)
    }

    public fun ext_add<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Agent, arg4: T1, arg5: T2) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        assert_open(arg3);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(!0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 28);
        0x2::dynamic_field::add<ExtKey<T0, T1>, T2>(&mut arg3.id, v0, arg5);
    }

    public fun ext_borrow<T0, T1: copy + drop + store, T2: store>(arg0: &Agent, arg1: T1) : &T2 {
        let v0 = ExtKey<T0, T1>{key: arg1};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0), 29);
        0x2::dynamic_field::borrow<ExtKey<T0, T1>, T2>(&arg0.id, v0)
    }

    public fun ext_borrow_mut<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Agent, arg4: T1) : &mut T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        assert_open(arg3);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 29);
        0x2::dynamic_field::borrow_mut<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    public fun ext_exists<T0, T1: copy + drop + store>(arg0: &Agent, arg1: T1) : bool {
        let v0 = ExtKey<T0, T1>{key: arg1};
        0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0)
    }

    public fun ext_remove<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Agent, arg4: T1) : T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        assert_open(arg3);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 29);
        0x2::dynamic_field::remove<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    fun forget(arg0: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: u64) {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid_mut(arg0);
        let v1 = ProposalKey{id: arg1};
        0x2::dynamic_field::remove<ProposalKey, Proposal>(v0, v1);
        let v2 = ProposalsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<ProposalsKey, Proposals>(v0, v2);
        v3.pending = v3.pending - 1;
    }

    public fun group_run_granted(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &Agent, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: address, arg6: u64, arg7: &vector<u8>, arg8: &vector<u8>, arg9: &vector<u8>, arg10: &0x2::clock::Clock) : bool {
        let v0 = if (!timely(arg6, arg10)) {
            true
        } else if (0x1::vector::length<u8>(arg7) != 32) {
            true
        } else {
            !device_key(arg9)
        };
        if (v0) {
            return false
        };
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::session_address(arg9);
        if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg4, v1, arg10)) {
            return false
        };
        if (!serves(arg0, arg1, arg2, arg3) || !may_ask(arg0, arg1, arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg4, v1, arg10))) {
            return false
        };
        let v2 = group_run_message(arg4, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg0), 0x2::object::id<Agent>(arg3), arg5, arg6, arg7);
        0x2::ecdsa_r1::secp256r1_verify(arg8, arg9, &v2, 1)
    }

    public fun group_run_message(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: address, arg4: u64, arg5: &vector<u8>) : vector<u8> {
        let v0 = b"reef-agent-group-run:v1";
        let v1 = 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        0x1::vector::append<u8>(&mut v0, *arg5);
        v0
    }

    public fun has_agent(arg0: &AgentIndex, arg1: address) : bool {
        0x2::table::contains<address, Mine>(&arg0.agents, arg1)
    }

    public fun has_proposal(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: u64) : bool {
        let v0 = ProposalKey{id: arg1};
        0x2::dynamic_field::exists<ProposalKey>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0), v0)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AgentIndex{
            id     : 0x2::object::new(arg0),
            agents : 0x2::table::new<address, Mine>(arg0),
        };
        0x2::transfer::share_object<AgentIndex>(v0);
    }

    public fun is_default(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &Agent) : bool {
        let v0 = policy(arg0);
        v0.default_agent == 0x1::option::some<address>(address_of(arg1))
    }

    public fun is_removed(arg0: &Agent) : bool {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::is_closed(&arg0.version)
    }

    public(friend) entry fun leave(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut Agent, arg2: 0x2::object::ID, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_open(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert!(arg1.account == v0, 9);
        if (0x2::vec_map::contains<0x2::object::ID, Seat>(&arg1.groups, &arg2)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, Seat>(&mut arg1.groups, &arg2);
        };
        let v3 = AgentServes{
            agent_id   : 0x2::object::id<Agent>(arg1),
            account    : v0,
            group_id   : arg2,
            on         : false,
            unattended : false,
        };
        0x2::event::emit_authenticated<AgentServes>(v3);
    }

    public fun level_act() : u8 {
        3
    }

    public fun level_for(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x1::string::String, arg2: address) : u8 {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0);
        let v1 = PolicyKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PolicyKey>(v0, v1)) {
            return 2
        };
        let v2 = PolicyKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow<PolicyKey, AgentPolicy>(v0, v2);
        let v4 = if (0x2::vec_map::contains<0x1::string::String, u8>(&v3.apps, arg1)) {
            *0x2::vec_map::get<0x1::string::String, u8>(&v3.apps, arg1)
        } else {
            v3.default_level
        };
        if (0x2::vec_map::contains<address, u8>(&v3.agents, &arg2)) {
            let v6 = *0x2::vec_map::get<address, u8>(&v3.agents, &arg2);
            if (v6 < v4) {
                v6
            } else {
                v4
            }
        } else {
            v4
        }
    }

    public fun level_off() : u8 {
        0
    }

    public fun level_propose() : u8 {
        2
    }

    public fun level_read() : u8 {
        1
    }

    public fun max_agents() : u64 {
        8
    }

    public fun max_pending() : u64 {
        256
    }

    public fun max_run_ms() : u64 {
        3600000
    }

    public fun max_sealed_args() : u64 {
        16384
    }

    public fun may_ask(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        let v0 = policy(arg0);
        let v1 = v0.askers;
        v1 == 0 && 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg0, arg1, arg2, arg3) || v1 == 1 && 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_writer(arg0, arg1, arg2, arg3) || 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg0, arg1, arg2, arg3)
    }

    public fun min_version(arg0: &Agent) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::min_value(&arg0.version)
    }

    public fun model(arg0: &Agent) : &0x1::string::String {
        &arg0.model
    }

    public fun name(arg0: &Agent) : &0x1::string::String {
        &arg0.name
    }

    public fun next_proposal(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup) : u64 {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0);
        let v1 = ProposalsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ProposalsKey>(v0, v1)) {
            let v3 = ProposalsKey{dummy_field: false};
            0x2::dynamic_field::borrow<ProposalsKey, Proposals>(v0, v3).next
        } else {
            1
        }
    }

    public fun pending(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup) : u64 {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0);
        let v1 = ProposalsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ProposalsKey>(v0, v1)) {
            let v3 = ProposalsKey{dummy_field: false};
            0x2::dynamic_field::borrow<ProposalsKey, Proposals>(v0, v3).pending
        } else {
            0
        }
    }

    public fun policy(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup) : AgentPolicy {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0);
        let v1 = PolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PolicyKey>(v0, v1)) {
            let v3 = PolicyKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PolicyKey, AgentPolicy>(v0, v3)
        } else {
            let v4 = if (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_open_join(arg0)) {
                2
            } else {
                1
            };
            AgentPolicy{default_level: 2, apps: 0x2::vec_map::empty<0x1::string::String, u8>(), agents: 0x2::vec_map::empty<address, u8>(), allow_dev: false, default_agent: 0x1::option::none<address>(), askers: v4}
        }
    }

    public fun policy_agents(arg0: &AgentPolicy) : &0x2::vec_map::VecMap<address, u8> {
        &arg0.agents
    }

    public fun policy_allow_dev(arg0: &AgentPolicy) : bool {
        arg0.allow_dev
    }

    public fun policy_apps(arg0: &AgentPolicy) : &0x2::vec_map::VecMap<0x1::string::String, u8> {
        &arg0.apps
    }

    public fun policy_askers(arg0: &AgentPolicy) : u8 {
        arg0.askers
    }

    public fun policy_default_agent(arg0: &AgentPolicy) : 0x1::option::Option<address> {
        arg0.default_agent
    }

    public fun policy_default_level(arg0: &AgentPolicy) : u8 {
        arg0.default_level
    }

    public fun proposal(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: u64) : Proposal {
        assert!(has_proposal(arg0, arg1), 20);
        let v0 = ProposalKey{id: arg1};
        *0x2::dynamic_field::borrow<ProposalKey, Proposal>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid(arg0), v0)
    }

    public fun proposal_action(arg0: &Proposal) : &0x1::string::String {
        &arg0.action
    }

    public fun proposal_agent(arg0: &Proposal) : address {
        arg0.agent
    }

    public fun proposal_app(arg0: &Proposal) : &0x1::string::String {
        &arg0.app
    }

    public fun proposal_args_digest(arg0: &Proposal) : &vector<u8> {
        &arg0.args_digest
    }

    public fun proposal_by(arg0: &Proposal) : address {
        arg0.by
    }

    public fun proposal_created_ms(arg0: &Proposal) : u64 {
        arg0.created_ms
    }

    public fun proposal_expires_ms(arg0: &Proposal) : u64 {
        arg0.expires_ms
    }

    public fun proposal_for(arg0: &Proposal) : 0x1::option::Option<address> {
        arg0.for_account
    }

    public fun proposal_run(arg0: &Proposal) : &vector<u8> {
        &arg0.run
    }

    public fun proposal_sealed_args(arg0: &Proposal) : &vector<u8> {
        &arg0.sealed_args
    }

    public(friend) entry fun propose(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: address, arg8: 0x1::option::Option<address>, arg9: vector<u8>, arg10: u64, arg11: u64, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_serving(arg1, arg2, arg12, arg13);
        let v1 = if (0x1::string::length(&arg3) > 0) {
            if (0x1::string::length(&arg3) <= 32) {
                if (0x1::string::length(&arg4) > 0) {
                    0x1::string::length(&arg4) <= 64
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 6);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 17);
        assert!(0x1::vector::length<u8>(&arg6) <= 16384 && 0x1::vector::length<u8>(&arg9) <= 32, 6);
        let v2 = if (arg10 == 0) {
            604800000
        } else {
            arg10
        };
        assert!(v2 >= 60000 && v2 <= 2592000000, 18);
        assert!(level_for(arg1, &arg3, arg7) >= 2, 16);
        let v3 = 0x2::clock::timestamp_ms(arg12);
        let v4 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid_mut(arg1);
        let v5 = ProposalsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<ProposalsKey>(v4, v5)) {
            let v6 = ProposalsKey{dummy_field: false};
            let v7 = Proposals{
                next    : 1,
                pending : 0,
            };
            0x2::dynamic_field::add<ProposalsKey, Proposals>(v4, v6, v7);
        };
        let v8 = ProposalsKey{dummy_field: false};
        let v9 = 0x2::dynamic_field::borrow_mut<ProposalsKey, Proposals>(v4, v8);
        assert!(v9.pending < 256, 19);
        let v10 = v9.next;
        assert!(v10 == arg11, 27);
        v9.next = v10 + 1;
        v9.pending = v9.pending + 1;
        let v11 = v3 + v2;
        let v12 = ProposalKey{id: v10};
        let v13 = Proposal{
            app         : arg3,
            action      : arg4,
            args_digest : arg5,
            sealed_args : arg6,
            agent       : arg7,
            for_account : arg8,
            run         : arg9,
            by          : v0,
            created_ms  : v3,
            expires_ms  : v11,
        };
        0x2::dynamic_field::add<ProposalKey, Proposal>(v4, v12, v13);
        let v14 = Proposed{
            group_id    : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            id          : v10,
            app         : arg3,
            action      : arg4,
            agent       : arg7,
            for_account : arg8,
            by          : v0,
            expires_ms  : v11,
        };
        0x2::event::emit<Proposed>(v14);
    }

    public fun provider(arg0: &Agent) : u64 {
        arg0.provider
    }

    public(friend) entry fun prune_lapsed(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: vector<u64>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x1::vector::reverse<u64>(&mut arg2);
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg2)) {
            let v1 = 0x1::vector::pop_back<u64>(&mut arg2);
            let v2 = if (has_proposal(arg1, v1)) {
                let v3 = proposal(arg1, v1);
                0x2::clock::timestamp_ms(arg3) >= v3.expires_ms
            } else {
                false
            };
            if (v2) {
                forget(arg1, v1);
                let v4 = ProposalClosed{
                    group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
                    id       : v1,
                    approved : false,
                    lapsed   : true,
                    by       : 0x2::tx_context::sender(arg4),
                };
                0x2::event::emit<ProposalClosed>(v4);
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<u64>(arg2);
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Agent, arg2: u64) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::raise_min(0x2::object::id<Agent>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun reject_proposal(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg6, arg7);
        let v1 = proposal(arg1, arg5);
        assert!(v1.for_account == 0x1::option::some<address>(v0) || 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg1, arg2, arg3, v0), 23);
        forget(arg1, arg5);
        let v2 = ProposalClosed{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            id       : arg5,
            approved : false,
            lapsed   : false,
            by       : v0,
        };
        0x2::event::emit<ProposalClosed>(v2);
    }

    public(friend) entry fun rename(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut Agent, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: 0x1::string::String, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_open(arg1);
        assert!(arg1.account == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg4, arg5), 9);
        assert!(0x1::string::length(&arg3) <= 48, 6);
        arg1.name = arg3;
    }

    public fun run_grant_message(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: 0x2::object::ID, arg2: address, arg3: u64, arg4: &vector<u8>) : vector<u8> {
        let v0 = b"reef-agent-run:v1";
        let v1 = 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, *arg4);
        v0
    }

    public fun run_granted(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: &Agent, arg2: address, arg3: u64, arg4: &vector<u8>, arg5: &vector<u8>, arg6: &vector<u8>, arg7: &0x2::clock::Clock) : bool {
        let v0 = if (is_removed(arg1)) {
            true
        } else if (!timely(arg3, arg7)) {
            true
        } else if (0x1::vector::length<u8>(arg4) != 32) {
            true
        } else {
            !device_key(arg6)
        };
        if (v0) {
            return false
        };
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::session_address(arg6);
        if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg0, v1, arg7) || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg0, v1, arg7) != arg1.account) {
            return false
        };
        let v2 = run_grant_message(arg0, 0x2::object::id<Agent>(arg1), arg2, arg3, arg4);
        0x2::ecdsa_r1::secp256r1_verify(arg5, arg6, &v2, 1)
    }

    public fun seat(arg0: &Agent, arg1: 0x2::object::ID) : Seat {
        *0x2::vec_map::get<0x2::object::ID, Seat>(&arg0.groups, &arg1)
    }

    public fun seat_daily_limit(arg0: &Seat) : u64 {
        arg0.daily_limit
    }

    public fun seat_owner_epoch(arg0: &Seat) : u64 {
        arg0.owner_epoch
    }

    public fun seat_secrets(arg0: &Seat) : &0x2::vec_set::VecSet<0x1::string::String> {
        &arg0.secrets
    }

    public fun seat_unattended(arg0: &Seat) : bool {
        arg0.unattended
    }

    public(friend) entry fun serve(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut Agent, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: vector<0x1::string::String>, arg5: bool, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2);
        assert_open(arg1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg7, arg8);
        assert!(arg1.account == v1, 9);
        assert!(0x1::vector::length<0x1::string::String>(&arg4) <= 16, 5);
        let v2 = 0x2::vec_set::empty<0x1::string::String>();
        0x1::vector::reverse<0x1::string::String>(&mut arg4);
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x1::string::String>(&arg4)) {
            let v4 = 0x1::vector::pop_back<0x1::string::String>(&mut arg4);
            assert!(0x1::string::length(&v4) > 0 && 0x1::string::length(&v4) <= 48, 6);
            0x2::vec_set::insert<0x1::string::String>(&mut v2, v4);
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(arg4);
        let v5 = Seat{
            secrets     : v2,
            unattended  : arg5,
            daily_limit : arg6,
            owner_epoch : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg2),
        };
        if (0x2::vec_map::contains<0x2::object::ID, Seat>(&arg1.groups, &v0)) {
            *0x2::vec_map::get_mut<0x2::object::ID, Seat>(&mut arg1.groups, &v0) = v5;
        } else {
            assert!(0x2::vec_map::length<0x2::object::ID, Seat>(&arg1.groups) < 64, 5);
            0x2::vec_map::insert<0x2::object::ID, Seat>(&mut arg1.groups, v0, v5);
        };
        let v6 = AgentServes{
            agent_id   : 0x2::object::id<Agent>(arg1),
            account    : v1,
            group_id   : v0,
            on         : true,
            unattended : arg5,
        };
        0x2::event::emit_authenticated<AgentServes>(v6);
    }

    public fun serves(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &Agent) : bool {
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg0);
        if (0x2::vec_map::contains<0x2::object::ID, Seat>(&arg3.groups, &v0)) {
            if (0x2::vec_map::get<0x2::object::ID, Seat>(&arg3.groups, &v0).owner_epoch == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg0)) {
                if (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg0, arg1, arg2)) {
                    0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg0, arg1, arg2, address_of(arg3))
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

    public(friend) entry fun set_default(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut AgentIndex, arg2: &Agent, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert_open(arg2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert!(arg2.account == v0, 9);
        let v1 = 0x2::object::id<Agent>(arg2);
        0x2::table::borrow_mut<address, Mine>(&mut arg1.agents, v0).default = v1;
        let v2 = AgentDefault{
            agent_id : v1,
            account  : v0,
        };
        0x2::event::emit<AgentDefault>(v2);
    }

    public(friend) entry fun set_policy(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: u8, arg6: vector<0x1::string::String>, arg7: vector<u8>, arg8: vector<address>, arg9: vector<u8>, arg10: bool, arg11: 0x1::option::Option<address>, arg12: u8, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg13, arg14);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg1, arg2, arg3, v0), 2);
        assert!(arg5 <= 3 && arg12 <= 2, 4);
        assert!(0x1::vector::length<0x1::string::String>(&arg6) == 0x1::vector::length<u8>(&arg7) && 0x1::vector::length<address>(&arg8) == 0x1::vector::length<u8>(&arg9), 24);
        assert!(0x1::vector::length<0x1::string::String>(&arg6) <= 64 && 0x1::vector::length<address>(&arg8) <= 256, 5);
        let v1 = 0x2::vec_map::empty<0x1::string::String, u8>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(&arg6)) {
            assert!(0x1::string::length(0x1::vector::borrow<0x1::string::String>(&arg6, v2)) > 0 && 0x1::string::length(0x1::vector::borrow<0x1::string::String>(&arg6, v2)) <= 32, 6);
            assert!(*0x1::vector::borrow<u8>(&arg7, v2) <= 3, 4);
            0x2::vec_map::insert<0x1::string::String, u8>(&mut v1, *0x1::vector::borrow<0x1::string::String>(&arg6, v2), *0x1::vector::borrow<u8>(&arg7, v2));
            v2 = v2 + 1;
        };
        let v3 = 0x2::vec_map::empty<address, u8>();
        v2 = 0;
        while (v2 < 0x1::vector::length<address>(&arg8)) {
            assert!(*0x1::vector::borrow<u8>(&arg9, v2) <= 3, 4);
            0x2::vec_map::insert<address, u8>(&mut v3, *0x1::vector::borrow<address>(&arg8, v2), *0x1::vector::borrow<u8>(&arg9, v2));
            v2 = v2 + 1;
        };
        if (0x1::option::is_some<address>(&arg11)) {
            assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg1, arg2, arg3, *0x1::option::borrow<address>(&arg11)), 7);
        };
        let v4 = AgentPolicy{
            default_level : arg5,
            apps          : v1,
            agents        : v3,
            allow_dev     : arg10,
            default_agent : arg11,
            askers        : arg12,
        };
        let v5 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid_mut(arg1);
        let v6 = PolicyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PolicyKey>(v5, v6)) {
            let v7 = PolicyKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<PolicyKey, AgentPolicy>(v5, v7) = v4;
        } else {
            let v8 = PolicyKey{dummy_field: false};
            0x2::dynamic_field::add<PolicyKey, AgentPolicy>(v5, v8, v4);
        };
        let v9 = AgentPolicySet{
            group_id      : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            default_level : arg5,
            allow_dev     : arg10,
            default_agent : arg11,
            askers        : arg12,
            by            : v0,
        };
        0x2::event::emit_authenticated<AgentPolicySet>(v9);
    }

    public fun shares(arg0: &Agent, arg1: 0x2::object::ID, arg2: &0x1::string::String) : bool {
        0x2::vec_map::contains<0x2::object::ID, Seat>(&arg0.groups, &arg1) && 0x2::vec_set::contains<0x1::string::String>(&0x2::vec_map::get<0x2::object::ID, Seat>(&arg0.groups, &arg1).secrets, arg2)
    }

    public fun source(arg0: &Agent) : u8 {
        arg0.source
    }

    public fun source_none() : u8 {
        0
    }

    public fun source_own_computer() : u8 {
        3
    }

    public fun source_own_key() : u8 {
        2
    }

    public fun source_platform() : u8 {
        1
    }

    fun timely(arg0: u64, arg1: &0x2::clock::Clock) : bool {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        v0 < arg0 && arg0 - v0 <= 3600000
    }

    public(friend) fun uid(arg0: &Agent) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Agent) : &mut 0x2::object::UID {
        assert_open(arg0);
        &mut arg0.id
    }

    public fun unattended_start_message(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: address, arg4: u64, arg5: &vector<u8>) : vector<u8> {
        let v0 = b"reef-agent-unattended:v1";
        let v1 = 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        0x1::vector::append<u8>(&mut v0, *arg5);
        v0
    }

    public fun unattended_started(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &Agent, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg6: address, arg7: u64, arg8: &vector<u8>, arg9: &vector<u8>, arg10: &vector<u8>, arg11: &0x2::clock::Clock) : bool {
        if (!timely(arg7, arg11) || 0x1::vector::length<u8>(arg8) != 32) {
            return false
        };
        let v0 = if (!serves(arg0, arg1, arg2, arg3)) {
            true
        } else {
            let v1 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg0);
            !0x2::vec_map::get<0x2::object::ID, Seat>(&arg3.groups, &v1).unattended
        };
        if (v0) {
            return false
        };
        if (!is_default(arg0, arg3)) {
            return false
        };
        if (!0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg0, arg5, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_address(arg10), arg11)) {
            return false
        };
        let v2 = unattended_start_message(arg4, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg0), 0x2::object::id<Agent>(arg3), arg6, arg7, arg8);
        0x2::ed25519::ed25519_verify(arg9, arg10, &v2)
    }

    // decompiled from Move bytecode v7
}

