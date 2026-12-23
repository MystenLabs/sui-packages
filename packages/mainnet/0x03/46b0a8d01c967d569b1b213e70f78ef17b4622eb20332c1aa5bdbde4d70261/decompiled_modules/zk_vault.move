module 0x346b0a8d01c967d569b1b213e70f78ef17b4622eb20332c1aa5bdbde4d70261::zk_vault {
    struct VaultPolicy has key {
        id: 0x2::object::UID,
        admin: address,
        approved: vector<address>,
    }

    struct VaultPolicyCreated has copy, drop {
        policy_id: 0x2::object::ID,
        admin: address,
    }

    struct AutopilotPolicy has key {
        id: 0x2::object::UID,
        owner: address,
        keeper: address,
        session_vault_id: 0x2::object::ID,
        paused: bool,
        expires_at_ms: u64,
    }

    struct AutopilotPolicyCreated has copy, drop {
        policy_id: 0x2::object::ID,
        owner: address,
        keeper: address,
        session_vault_id: 0x2::object::ID,
        expires_at_ms: u64,
    }

    public fun add_approved(arg0: &mut VaultPolicy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 2);
        assert!(arg1 != @0x0, 5);
        if (!0x1::vector::contains<address>(&arg0.approved, &arg1)) {
            0x1::vector::push_back<address>(&mut arg0.approved, arg1);
        };
    }

    fun check_policy(arg0: vector<u8>, arg1: &VaultPolicy, arg2: address) : bool {
        is_prefix(0x2::object::uid_to_bytes(&arg1.id), arg0) && 0x1::vector::contains<address>(&arg1.approved, &arg2)
    }

    public fun create(arg0: vector<address>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        if (!0x1::vector::contains<address>(&arg0, &v0)) {
            0x1::vector::push_back<address>(&mut arg0, v0);
        };
        let v1 = VaultPolicy{
            id       : 0x2::object::new(arg1),
            admin    : v0,
            approved : arg0,
        };
        let v2 = VaultPolicyCreated{
            policy_id : 0x2::object::id<VaultPolicy>(&v1),
            admin     : v0,
        };
        0x2::event::emit<VaultPolicyCreated>(v2);
        0x2::transfer::share_object<VaultPolicy>(v1);
    }

    public fun create_autopilot_policy(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0 != @0x0, 5);
        assert!(arg2 > 0, 6);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = AutopilotPolicy{
            id               : 0x2::object::new(arg3),
            owner            : v0,
            keeper           : arg0,
            session_vault_id : arg1,
            paused           : false,
            expires_at_ms    : arg2,
        };
        let v2 = AutopilotPolicyCreated{
            policy_id        : 0x2::object::id<AutopilotPolicy>(&v1),
            owner            : v0,
            keeper           : arg0,
            session_vault_id : arg1,
            expires_at_ms    : arg2,
        };
        0x2::event::emit<AutopilotPolicyCreated>(v2);
        0x2::transfer::share_object<AutopilotPolicy>(v1);
    }

    entry fun create_entry(arg0: vector<address>, arg1: &mut 0x2::tx_context::TxContext) {
        create(arg0, arg1);
    }

    public fun extend_autopilot_expiry(arg0: &mut AutopilotPolicy, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 2);
        assert!(arg1 > 0, 6);
        arg0.expires_at_ms = arg1;
    }

    fun is_prefix(arg0: vector<u8>, arg1: vector<u8>) : bool {
        if (0x1::vector::length<u8>(&arg0) > 0x1::vector::length<u8>(&arg1)) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(&arg0)) {
            if (*0x1::vector::borrow<u8>(&arg0, v0) != *0x1::vector::borrow<u8>(&arg1, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun remove_approved(arg0: &mut VaultPolicy, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 2);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg0.approved, &arg1);
        if (v0) {
            0x1::vector::remove<address>(&mut arg0.approved, v1);
        };
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &VaultPolicy, arg2: &0x2::tx_context::TxContext) {
        assert!(check_policy(arg0, arg1, 0x2::tx_context::sender(arg2)), 1);
    }

    entry fun seal_approve_autopilot(arg0: vector<u8>, arg1: &AutopilotPolicy, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(is_prefix(0x2::object::uid_to_bytes(&arg1.id), arg0), 1);
        assert!(0x2::tx_context::sender(arg3) == arg1.keeper, 1);
        assert!(!arg1.paused, 3);
        assert!(0x2::clock::timestamp_ms(arg2) <= arg1.expires_at_ms, 4);
    }

    public fun set_autopilot_paused(arg0: &mut AutopilotPolicy, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 2);
        arg0.paused = arg1;
    }

    // decompiled from Move bytecode v7
}

