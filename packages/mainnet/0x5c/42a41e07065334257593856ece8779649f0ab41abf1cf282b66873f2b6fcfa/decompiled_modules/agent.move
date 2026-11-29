module 0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::agent {
    struct AgentCapsule has store, key {
        id: 0x2::object::UID,
        machine_id: 0x2::object::ID,
        name: 0x1::string::String,
        role: 0x1::string::String,
        memory_blob_id: u256,
        runs: u64,
        status: u8,
        lean_gate_hash: vector<u8>,
    }

    struct AgentSpawned has copy, drop {
        agent_id: 0x2::object::ID,
        machine_id: 0x2::object::ID,
        owner: address,
        name: 0x1::string::String,
        role: 0x1::string::String,
        memory_blob_id: u256,
        lean_gate_hash: vector<u8>,
    }

    struct AgentCheckpointed has copy, drop {
        agent_id: 0x2::object::ID,
        machine_id: 0x2::object::ID,
        previous_memory_blob_id: u256,
        memory_blob_id: u256,
        runs: u64,
        status: u8,
        epoch: u64,
    }

    public fun id(arg0: &AgentCapsule) : 0x2::object::ID {
        0x2::object::id<AgentCapsule>(arg0)
    }

    fun assert_authorized(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: &AgentCapsule, arg2: &0x2::tx_context::TxContext) {
        assert!(0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::owner(arg0) == 0x2::tx_context::sender(arg2), 5);
        assert!(arg1.machine_id == 0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::id(arg0), 6);
    }

    public fun checkpoint_memory(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: &mut AgentCapsule, arg2: u256, arg3: &0x2::tx_context::TxContext) {
        assert_authorized(arg0, arg1, arg3);
        assert!(arg1.status != 2, 7);
        assert!(arg2 != 0, 3);
        let v0 = arg1.runs + 1;
        arg1.memory_blob_id = arg2;
        arg1.runs = v0;
        arg1.status = 1;
        let v1 = AgentCheckpointed{
            agent_id                : 0x2::object::id<AgentCapsule>(arg1),
            machine_id              : arg1.machine_id,
            previous_memory_blob_id : arg1.memory_blob_id,
            memory_blob_id          : arg2,
            runs                    : v0,
            status                  : arg1.status,
            epoch                   : 0x2::tx_context::epoch(arg3),
        };
        0x2::event::emit<AgentCheckpointed>(v1);
    }

    entry fun create_agent(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: u256, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = spawn_agent(arg0, arg1, arg2, arg3, arg4, arg5);
        0x2::transfer::public_transfer<AgentCapsule>(v0, 0x2::tx_context::sender(arg5));
    }

    public fun lean_gate_hash(arg0: &AgentCapsule) : &vector<u8> {
        &arg0.lean_gate_hash
    }

    public fun machine_id(arg0: &AgentCapsule) : 0x2::object::ID {
        arg0.machine_id
    }

    public fun memory_blob_id(arg0: &AgentCapsule) : u256 {
        arg0.memory_blob_id
    }

    public fun name(arg0: &AgentCapsule) : &0x1::string::String {
        &arg0.name
    }

    public fun pause_agent(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: &mut AgentCapsule, arg2: &0x2::tx_context::TxContext) {
        assert_authorized(arg0, arg1, arg2);
        assert!(arg1.status != 2, 8);
        arg1.status = 2;
    }

    public fun resume_agent(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: &mut AgentCapsule, arg2: &0x2::tx_context::TxContext) {
        assert_authorized(arg0, arg1, arg2);
        assert!(arg1.status == 2, 9);
        arg1.status = 1;
    }

    public fun role(arg0: &AgentCapsule) : &0x1::string::String {
        &arg0.role
    }

    public fun runs(arg0: &AgentCapsule) : u64 {
        arg0.runs
    }

    public fun spawn_agent(arg0: &0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::TuskMachine, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: u256, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) : AgentCapsule {
        let v0 = 0x2::tx_context::sender(arg5);
        assert!(0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::owner(arg0) == v0, 5);
        assert!(!0x1::string::is_empty(&arg1), 1);
        assert!(!0x1::string::is_empty(&arg2), 2);
        assert!(arg3 != 0, 3);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 4);
        let v1 = 0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine::id(arg0);
        let v2 = 0x2::object::new(arg5);
        let v3 = AgentSpawned{
            agent_id       : 0x2::object::uid_to_inner(&v2),
            machine_id     : v1,
            owner          : v0,
            name           : arg1,
            role           : arg2,
            memory_blob_id : arg3,
            lean_gate_hash : arg4,
        };
        0x2::event::emit<AgentSpawned>(v3);
        AgentCapsule{
            id             : v2,
            machine_id     : v1,
            name           : arg1,
            role           : arg2,
            memory_blob_id : arg3,
            runs           : 0,
            status         : 0,
            lean_gate_hash : arg4,
        }
    }

    public fun status(arg0: &AgentCapsule) : u8 {
        arg0.status
    }

    public fun status_active() : u8 {
        1
    }

    public fun status_idle() : u8 {
        0
    }

    public fun status_paused() : u8 {
        2
    }

    // decompiled from Move bytecode v7
}

